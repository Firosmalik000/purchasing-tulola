<?php

namespace App\Http\Controllers\Central;

use App\Actions\Orders\CancelPurchaseOrder;
use App\Actions\Orders\PlacePurchaseOrder;
use App\Actions\Orders\UpdatePurchaseOrder;
use App\Enums\PurchaseOrderStatus;
use App\Enums\PurchaseRequestItemType;
use App\Http\Controllers\Controller;
use App\Http\Requests\Central\FilterPurchaseOrdersRequest;
use App\Http\Requests\Central\UpdatePurchaseOrderRequest;
use App\Models\PurchaseOrder;
use App\Services\PdfDocument;
use App\Services\PurchasingNotificationService;
use App\Services\PurchasingTimeline;
use App\Support\Paging;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Http\Response as HttpResponse;
use Illuminate\Support\Facades\Gate;
use Inertia\Inertia;
use Inertia\Response;

class PurchaseOrderController extends Controller
{
    public function index(FilterPurchaseOrdersRequest $request): Response
    {
        $filters = $request->validated();
        $keyword = trim((string) ($filters['keyword'] ?? ''));
        $dateFrom = $filters['date_from'] ?? now()->startOfMonth()->toDateString();
        $dateTo = $filters['date_to'] ?? now()->endOfMonth()->toDateString();
        $status = (string) ($filters['status'] ?? '') ?: PurchaseOrderStatus::DRAFT->value;

        $baseQuery = PurchaseOrder::query()
            ->when($dateFrom, fn ($query) => $query->where('order_date', '>=', $dateFrom))
            ->when($dateTo, fn ($query) => $query->where('order_date', '<=', $dateTo))
            ->when($keyword !== '', fn ($query) => $query->where(fn ($search) => $search
                ->where('number', 'like', "%{$keyword}%")
                ->orWhereHas('purchaseRequest', fn ($requests) => $requests->where('number', 'like', "%{$keyword}%")
                    ->orWhereHas('store', fn ($stores) => $stores->where('name', 'like', "%{$keyword}%")->orWhere('code', 'like', "%{$keyword}%")))));

        $statusRows = (clone $baseQuery)
            ->selectRaw('status, COUNT(*) as total')
            ->groupBy('status')
            ->pluck('total', 'status');

        $statusCounts = ['ALL' => 0];
        foreach (PurchaseOrderStatus::cases() as $case) {
            $count = (int) ($statusRows[$case->value] ?? 0);
            $statusCounts[$case->value] = $count;
            $statusCounts['ALL'] += $count;
        }

        return Inertia::render('central/orders/index', [
            'orders' => (clone $baseQuery)->with(['purchaseRequest.store:id,code,name', 'creator:id,name'])->withCount('items')
                ->when($status !== 'ALL', fn ($query) => $query->where('status', $status))
                ->orderByRaw('CASE WHEN status = ? THEN 0 ELSE 1 END', [PurchaseOrderStatus::DRAFT->value])
                ->latest('order_date')
                ->latest('created_at')
                ->latest('id')
                ->paginate(Paging::perPage($request))->withQueryString(),
            'statusCounts' => $statusCounts,
            'statuses' => collect(PurchaseOrderStatus::cases())->map(fn ($case) => ['value' => $case->value, 'label' => $case->label()]),
            'filters' => [
                'status' => $status,
                'keyword' => $keyword,
                'date_from' => (string) $dateFrom,
                'date_to' => (string) $dateTo,
            ],
        ]);
    }

    public function show(Request $request, PurchaseOrder $purchaseOrder, PurchasingTimeline $timeline): Response
    {
        Gate::authorize('view', $purchaseOrder);
        $purchaseOrder->load([
            'purchaseRequest.store:id,code,name',
            'purchaseRequest.items:id,purchase_request_id,type,name,unit_id,requested_quantity,approved_quantity,bank_quantity,bank_ordered_at,status',
            'purchaseRequest.items.unit:id,name,symbol',
            'creator:id,name',
            'items.item:id,sku,name',
            'items.unit:id,name,symbol',
            'items.allocations.purchaseRequestItem.purchaseRequest.store:id,code,name',
            'receipts.store:id,code,name',
            'receipts.receiver:id,name',
            'receipts.items',
        ]);

        return Inertia::render('central/orders/show', [
            'timeline' => $timeline->forOrder($purchaseOrder),
            'purchaseOrder' => $purchaseOrder,
            'canUpdate' => $request->user()->can('update', $purchaseOrder),
            'canPlace' => $request->user()->can('place', $purchaseOrder),
            'canCancel' => $request->user()->can('cancel', $purchaseOrder),
        ]);
    }

    public function update(UpdatePurchaseOrderRequest $request, PurchaseOrder $purchaseOrder, UpdatePurchaseOrder $action): RedirectResponse
    {
        $action->handle($purchaseOrder, $request->user(), $request->validated());

        return back()->with('success', 'Order dalam proses berhasil diperbarui.');
    }

    public function place(Request $request, PurchaseOrder $purchaseOrder, PlacePurchaseOrder $action, PurchasingNotificationService $notifications): RedirectResponse
    {
        Gate::authorize('place', $purchaseOrder);
        $order = $action->handle($purchaseOrder);
        $notifications->sendPurchaseOrderPlaced($order);

        $destinationName = $purchaseOrder->purchaseRequest?->store->name ?? 'toko';

        return back()->with('success', "Order internal {$purchaseOrder->number} berhasil dikirim ke {$destinationName} dan sekarang menunggu penerimaan toko.");
    }

    public function cancel(Request $request, PurchaseOrder $purchaseOrder, CancelPurchaseOrder $action): RedirectResponse
    {
        Gate::authorize('cancel', $purchaseOrder);
        $action->handle($purchaseOrder);

        return to_route('central.orders.show', $purchaseOrder)->with('success', 'Order dibatalkan.');
    }

    public function print(Request $request, PurchaseOrder $purchaseOrder): HttpResponse
    {
        Gate::authorize('view', $purchaseOrder);
        $orderData = $this->prepareOrderPrintData($purchaseOrder);

        return response()->view('pdf.order', [
            'order' => $orderData,
            'purchaseOrder' => $purchaseOrder,
            'print' => true,
            'autoPrint' => $request->boolean('auto_print', false),
        ]);
    }

    public function pdf(Request $request, PurchaseOrder $purchaseOrder): HttpResponse
    {
        Gate::authorize('view', $purchaseOrder);
        $orderData = $this->prepareOrderPrintData($purchaseOrder);

        $pdf = app(PdfDocument::class)->render('pdf.order', [
            'order' => $orderData,
            'purchaseOrder' => $purchaseOrder,
            'print' => false,
            'autoPrint' => false,
        ], 'portrait');

        $filename = 'Order-'.$purchaseOrder->number.'.pdf';

        return response($pdf, 200, [
            'Content-Type' => 'application/pdf',
            'Content-Disposition' => 'inline; filename="'.$filename.'"',
        ]);
    }

    /**
     * @return array<string, mixed>
     */
    private function prepareOrderPrintData(PurchaseOrder $purchaseOrder): array
    {
        $purchaseOrder->loadMissing([
            'purchaseRequest.store:id,code,name,address',
            'creator:id,name',
            'items.item:id,sku,name,item_category_id',
            'items.item.category:id,name',
            'items.unit:id,name,symbol',
            'items.allocations.purchaseRequestItem.purchaseRequest.store:id,code,name,address',
            'receipts.store:id,code,name',
            'receipts.receiver:id,name',
            'receipts.items',
        ]);

        $sourceRequests = $purchaseOrder->items
            ->flatMap(fn ($item) => $item->allocations)
            ->map(fn ($allocation) => $allocation->purchaseRequestItem?->purchaseRequest)
            ->filter()->unique('id');
        if ($sourceRequests->isEmpty() && $purchaseOrder->purchaseRequest) {
            $sourceRequests->push($purchaseOrder->purchaseRequest);
        }
        $targetStores = $sourceRequests->map(fn ($source) => $source->store)->filter()->unique('id')->sortBy('code')->values();
        $targetStore = $targetStores->count() === 1 ? $targetStores->first() : null;

        $items = $purchaseOrder->items->map(function ($item, int $index) use ($purchaseOrder) {
            $isStock = $item->item_type === PurchaseRequestItemType::STOCK;
            $name = $isStock ? ($item->item->name ?? '—') : ($item->name ?? 'Permintaan Khusus');
            $sku = $isStock ? ($item->item->sku ?? '—') : 'KHUSUS';
            $categoryName = $isStock ? ($item->item?->category->name ?? 'Stok Reguler') : 'Permintaan Khusus';

            $receivedQty = (int) $purchaseOrder->receipts->flatMap->items
                ->where('purchase_order_item_id', $item->id)
                ->sum('received_quantity');

            $orderedQty = (int) $item->quantity;
            $isComplete = $receivedQty >= $orderedQty;
            $isPartial = $receivedQty > 0 && ! $isComplete;

            $statusLabel = match (true) {
                $isComplete => 'Lengkap',
                $isPartial => 'Sebagian',
                default => 'Belum Diterima',
            };

            return [
                'no' => $index + 1,
                'id' => $item->id,
                'sku' => $sku,
                'name' => $name,
                'category' => $categoryName,
                'type' => $item->item_type->value,
                'type_label' => $isStock ? 'Stok Reguler' : 'Item Khusus',
                'quantity' => $orderedQty,
                'unit' => $item->unit->symbol,
                'received_quantity' => $receivedQty,
                'status_label' => $statusLabel,
            ];
        })->values()->all();

        $totalItems = count($items);
        $totalOrdered = (int) array_sum(array_column($items, 'quantity'));
        $totalReceived = (int) array_sum(array_column($items, 'received_quantity'));

        return [
            'id' => $purchaseOrder->id,
            'number' => $purchaseOrder->number,
            'order_date' => $purchaseOrder->order_date->translatedFormat('d F Y'),
            'order_date_raw' => $purchaseOrder->order_date->format('d/m/Y'),
            'expected_date' => $purchaseOrder->expected_date?->translatedFormat('d F Y') ?? '—',
            'status' => $purchaseOrder->status->value,
            'status_label' => $purchaseOrder->status->label(),
            'notes' => $purchaseOrder->notes,
            'request_number' => $sourceRequests->sortBy('number')->pluck('number')->implode(', ') ?: '—',
            'target_store' => $targetStore ? [
                'code' => $targetStore->code,
                'name' => $targetStore->name,
                'address' => $targetStore->address ?? null,
            ] : null,
            'target_store_name' => $targetStores->map(fn ($store) => "{$store->code} — {$store->name}")->implode('; ') ?: 'Internal / Pusat',
            'creator_name' => $purchaseOrder->creator->name,
            'items' => $items,
            'total_items' => $totalItems,
            'total_ordered' => $totalOrdered,
            'total_received' => $totalReceived,
            'printed_at' => now()->timezone('Asia/Jakarta')->format('d/m/Y H:i').' WIB',
            'printed_by' => auth()->user()->name,
        ];
    }
}
