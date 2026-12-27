<?php

namespace App\Http\Controllers\Central;

use App\Actions\Requests\ListCentralPurchaseRequests;
use App\Actions\Requests\ProcessPurchaseRequest;
use App\Actions\Requests\RejectPurchaseRequest;
use App\Enums\PurchaseRequestItemType;
use App\Enums\PurchaseRequestStatus;
use App\Http\Controllers\Controller;
use App\Http\Requests\Central\FilterPurchaseRequestsRequest;
use App\Http\Requests\Central\ProcessPurchaseRequestRequest;
use App\Http\Requests\Central\RejectPurchaseRequestRequest;
use App\Models\PurchaseOrder;
use App\Models\PurchaseRequest;
use App\Models\Store;
use App\Models\StoreStock;
use App\Services\CentralStockAvailability;
use App\Services\PurchasingTimeline;
use App\Support\Paging;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Gate;
use Inertia\Inertia;
use Inertia\Response;

class PurchaseRequestController extends Controller
{
    public function index(FilterPurchaseRequestsRequest $request, ListCentralPurchaseRequests $query): Response
    {
        $filters = $request->validated();
        $dateFrom = $filters['date_from'] ?? now()->startOfMonth()->toDateString();
        $dateTo = $filters['date_to'] ?? now()->endOfMonth()->toDateString();

        $filters['date_from'] = $dateFrom;
        $filters['date_to'] = $dateTo;
        $filters['status'] = (string) ($filters['status'] ?? '') ?: PurchaseRequestStatus::SUBMITTED->value;
        $filters['per_page'] = Paging::perPage($request);

        return Inertia::render('central/requests/index', [
            'requests' => $query->handle($filters),
            'statusCounts' => $query->statusCounts($filters),
            'stores' => Store::query()->orderBy('name')->get(['id', 'code', 'name']),
            'statuses' => collect(PurchaseRequestStatus::cases())
                ->reject(fn (PurchaseRequestStatus $status) => $status === PurchaseRequestStatus::DRAFT)
                ->map(fn (PurchaseRequestStatus $status) => ['value' => $status->value, 'label' => $status->label()])
                ->values(),
            'types' => collect(PurchaseRequestItemType::cases())->map(fn (PurchaseRequestItemType $type) => [
                'value' => $type->value,
                'label' => $type === PurchaseRequestItemType::STOCK ? 'Stok Reguler' : 'Permintaan Khusus',
            ]),
            'filters' => [
                'store_id' => (string) ($filters['store_id'] ?? ''),
                'status' => $filters['status'],
                'type' => (string) ($filters['type'] ?? ''),
                'date_from' => (string) $dateFrom,
                'date_to' => (string) $dateTo,
                'keyword' => (string) ($filters['keyword'] ?? ''),
            ],
        ]);
    }

    public function show(Request $request, PurchaseRequest $purchaseRequest, CentralStockAvailability $availability, PurchasingTimeline $timeline): Response
    {
        Gate::authorize('view', $purchaseRequest);
        $purchaseRequest->load([
            'store:id,code,name',
            'requester:id,name,email',
            'items.item:id,sku,name',
            'items.unit:id,name,symbol',
            'statusHistories' => fn ($query) => $query
                ->orderBy('created_at')->orderBy('id')
                ->whereNotIn('to_status', ['ORDERED', 'COMPLETED'])
                ->where(fn ($history) => $history
                    ->where('notes', '!=', 'Order internal dibatalkan.')
                    ->orWhereNull('notes')),
            'statusHistories.changer:id,name',
        ]);

        $stockLines = $purchaseRequest->items->where('type', PurchaseRequestItemType::STOCK);
        $stockItemIds = $stockLines->pluck('item_id')->all();
        $central = Store::centralStore();
        $available = $central ? $availability->available($central, $stockItemIds, excludeRequestId: $purchaseRequest->id) : [];
        $physical = $central && $stockItemIds !== []
            ? StoreStock::query()->where('store_id', $central->id)->whereIn('item_id', $stockItemIds)->pluck('quantity', 'item_id')
            : collect();
        $stockChecks = $stockLines->groupBy('item_id')->map(function ($lines, $itemId) use ($available, $physical) {
            return [
                'item_id' => (int) $itemId,
                'name' => $lines->first()->item->name ?? 'Barang tidak tersedia',
                'requested' => (int) $lines->sum('requested_quantity'),
                'available' => $available[$itemId] ?? 0,
                'physical' => (int) ($physical[$itemId] ?? 0),
            ];
        })->values();
        $relatedOrders = PurchaseOrder::query()
            ->where(fn ($query) => $query->where('purchase_request_id', $purchaseRequest->id)
                ->orWhereHas('items.allocations.purchaseRequestItem', fn ($query) => $query->where('purchase_request_id', $purchaseRequest->id)))
            ->orderByDesc('id')->get(['id', 'number'])
            ->filter(fn (PurchaseOrder $order) => $request->user()->can('view', $order))->values();

        return Inertia::render('central/requests/show', [
            'timeline' => $timeline->forRequest($purchaseRequest),
            'purchaseRequest' => $purchaseRequest,
            'canProcess' => $request->user()->can('process', $purchaseRequest),
            'stockChecks' => $stockChecks,
            'relatedOrders' => $relatedOrders,
            'canReject' => $request->user()->can('reject', $purchaseRequest),
        ]);
    }

    public function process(ProcessPurchaseRequestRequest $request, PurchaseRequest $purchaseRequest, ProcessPurchaseRequest $action): RedirectResponse
    {
        $action->handle($purchaseRequest, $request->user(), $request->validated('items'), $request->validated('notes'));

        return to_route('central.requests.show', $purchaseRequest)->with('success', 'Permintaan berhasil diproses.');
    }

    public function reject(RejectPurchaseRequestRequest $request, PurchaseRequest $purchaseRequest, RejectPurchaseRequest $action): RedirectResponse
    {
        $action->handle($purchaseRequest, $request->user(), $request->validated('reason'));

        return to_route('central.requests.show', $purchaseRequest)->with('success', 'Permintaan berhasil ditolak.');
    }
}
