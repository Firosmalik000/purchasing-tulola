<?php

namespace App\Http\Controllers\Central;

use App\Actions\Inventory\BulkAddStoreStock;
use App\Actions\Inventory\UpdateStoreStock;
use App\Actions\Inventory\UpdateStoreStockStandard;
use App\Enums\StockMovementType;
use App\Http\Controllers\Controller;
use App\Http\Requests\Central\BulkAddStoreStockRequest;
use App\Http\Requests\Central\UpdateStoreStockRequest;
use App\Http\Requests\Central\UpdateStoreStockStandardRequest;
use App\Models\Item;
use App\Models\ItemCategory;
use App\Models\PurchaseOrder;
use App\Models\Receipt;
use App\Models\StockBatch;
use App\Models\StockMovement;
use App\Models\Store;
use App\Models\StoreStock;
use App\Models\Supplier;
use App\Services\InventoryStockReportService;
use App\Support\Paging;
use Illuminate\Database\Eloquent\Collection;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Http\Response as HttpResponse;
use Illuminate\Pagination\LengthAwarePaginator;
use Illuminate\Support\Carbon;
use Illuminate\Support\Facades\Gate;
use Inertia\Inertia;
use Inertia\Response;
use Symfony\Component\HttpFoundation\StreamedResponse;

class InventoryController extends Controller
{
    public function index(Request $request): Response
    {
        Gate::authorize('viewAny', StoreStock::class);
        $centralStore = Store::centralStore() ?? Store::query()->where('is_active', true)->orderBy('id')->first();

        $storeId = $centralStore?->id;
        $search = trim((string) $request->string('search'));
        $tab = $request->string('tab')->toString() ?: 'stocks';
        $categoryId = $request->filled('category_id') ? (int) $request->input('category_id') : null;
        $status = $request->filled('status') ? (string) $request->input('status') : '';
        $movementType = $request->string('movement_type')->toString();

        $dateFrom = $request->filled('date_from')
            ? $request->string('date_from')->toString()
            : now()->startOfMonth()->toDateString();
        $dateTo = $request->filled('date_to')
            ? $request->string('date_to')->toString()
            : now()->endOfMonth()->toDateString();

        $movementsBaseQuery = StockMovement::query()
            ->when($storeId, fn ($query) => $query->where('store_id', $storeId))
            ->when($dateFrom, fn ($query) => $query->where('created_at', '>=', Carbon::parse($dateFrom)->startOfDay()))
            ->when($dateTo, fn ($query) => $query->where('created_at', '<=', Carbon::parse($dateTo)->endOfDay()))
            ->when($movementType !== '', fn ($query) => $query->where('movement_type', $movementType))
            ->when($categoryId !== null, fn ($query) => $query->whereHas('item', fn ($nested) => $nested->where('item_category_id', $categoryId)))
            ->when($search !== '', fn ($query) => $query->whereHas('item', fn ($nested) => $nested->where('sku', 'like', "%{$search}%")->orWhere('name', 'like', "%{$search}%")));

        $page = max(1, (int) $request->input('movement_page', 1));
        $perPage = Paging::perPage($request, 20);

        $groupRowsQuery = (clone $movementsBaseQuery)
            ->selectRaw("COALESCE(reference_type, 'mov') as grp_type")
            ->selectRaw('COALESCE(reference_id, id) as grp_id')
            ->selectRaw('MAX(id) as latest_id')
            ->groupByRaw("COALESCE(reference_type, 'mov'), COALESCE(reference_id, id)");

        $total = StockMovement::query()
            ->fromSub(clone $groupRowsQuery, 'movement_groups')
            ->count();

        $pageGroups = $groupRowsQuery
            ->orderByDesc('latest_id')
            ->forPage($page, $perPage)
            ->toBase()
            ->get();

        $transactionRows = [];
        if ($pageGroups->isNotEmpty()) {
            $pageMovements = (clone $movementsBaseQuery)
                ->with([
                    'item:id,sku,name,unit_id,item_category_id',
                    'item.category:id,name',
                    'item.unit:id,symbol',
                    'creator:id,name',
                    'supplier:id,code,name',
                    'store:id,code,name',
                    'reference',
                ])
                ->where(function ($query) use ($pageGroups): void {
                    foreach ($pageGroups as $group) {
                        $query->orWhere(function ($nested) use ($group): void {
                            if ($group->grp_type === 'mov') {
                                $nested->whereNull('reference_type')->where('id', (int) $group->grp_id);
                            } else {
                                $nested->where('reference_type', $group->grp_type)->where('reference_id', (int) $group->grp_id);
                            }
                        });
                    }
                })
                ->latest('id')
                ->get();

            $grouped = $pageMovements->groupBy(function (StockMovement $m) {
                if ($m->reference_type && $m->reference_id) {
                    return "{$m->reference_type}:{$m->reference_id}";
                }

                return "mov:{$m->id}";
            });

            $transactionRows = [];
            foreach ($pageGroups as $group) {
                $key = "{$group->grp_type}:{$group->grp_id}";
                /** @var Collection<int, StockMovement>|null $groupMovements */
                $groupMovements = $grouped->get($key);
                if (! $groupMovements || $groupMovements->isEmpty()) {
                    continue;
                }

                $first = $groupMovements->first();
                $reference = $first->reference;

                $batchNumber = match (true) {
                    $reference instanceof StockBatch => $reference->batch_number,
                    $reference instanceof Receipt => $reference->number,
                    $reference instanceof PurchaseOrder => $reference->number,
                    default => sprintf('REQ-%s-%04d', $first->created_at?->format('Ymd') ?? date('Ymd'), $first->id),
                };

                $totalItems = $groupMovements->count();
                $totalQuantityDiff = $groupMovements->sum('quantity_difference');

                $itemsDetail = [];
                foreach ($groupMovements->sortBy('id') as $m) {
                    $itemsDetail[] = [
                        'id' => $m->id,
                        'item_id' => $m->item_id,
                        'sku' => $m->item?->sku ?? '—',
                        'name' => $m->item?->name ?? '—',
                        'unit' => $m->item?->unit?->symbol ?? 'pcs',
                        'previous_quantity' => (int) $m->previous_quantity,
                        'new_quantity' => (int) $m->new_quantity,
                        'quantity_difference' => (int) $m->quantity_difference,
                        'unit_cost' => $m->unit_cost !== null ? (int) $m->unit_cost : null,
                    ];
                }

                $transactionRows[] = [
                    'id' => $first->id,
                    'batch_id' => $reference instanceof StockBatch ? $reference->id : null,
                    'batch_number' => $batchNumber,
                    'reference_type' => $first->reference_type,
                    'reference_id' => $first->reference_id,
                    'store_id' => $first->store_id,
                    'movement_type' => $first->movement_type->value ?? (string) $first->movement_type,
                    'reason' => $first->reason,
                    'notes' => $first->notes ?? ($reference instanceof StockBatch ? $reference->notes : null),
                    'supplier' => $first->supplier ? [
                        'id' => $first->supplier->id,
                        'code' => $first->supplier->code,
                        'name' => $first->supplier->name,
                    ] : null,
                    'creator' => $first->creator ? [
                        'id' => $first->creator->id,
                        'name' => $first->creator->name,
                    ] : null,
                    'created_at' => $first->created_at?->toISOString() ?? now()->toISOString(),
                    'total_items' => $totalItems,
                    'quantity_difference' => $totalQuantityDiff,
                    'previous_quantity' => $totalItems === 1 ? (int) $first->previous_quantity : null,
                    'new_quantity' => $totalItems === 1 ? (int) $first->new_quantity : null,
                    'item' => [
                        'id' => $totalItems === 1 ? $first->item?->id : null,
                        'sku' => $totalItems === 1 ? ($first->item?->sku ?? '—') : 'MULTI',
                        'name' => $totalItems === 1 ? ($first->item?->name ?? '—') : "{$totalItems} Item Kolektif",
                        'unit' => $totalItems === 1 ? ($first->item?->unit?->symbol ?? 'pcs') : null,
                    ],
                    'items' => $itemsDetail,
                ];
            }
        }

        $paginatedTransactions = new LengthAwarePaginator(
            $transactionRows,
            $total,
            $perPage,
            $page,
            [
                'path' => $request->url(),
                'query' => $request->query(),
                'pageName' => 'movement_page',
            ],
        );

        $itemsQuery = Item::query()
            ->select('items.*')
            ->with([
                'category:id,name',
                'unit:id,symbol',
                'stocks' => fn ($query) => $query->where('store_id', $storeId),
                'stockStandards' => fn ($query) => $query->where('store_id', $storeId),
            ])
            ->when($status === 'inactive', fn ($query) => $query->where('items.is_active', false), fn ($query) => $query->where('items.is_active', true))
            ->when($categoryId !== null, fn ($query) => $query->where('items.item_category_id', $categoryId))
            ->when($search !== '', fn ($query) => $query->where(fn ($nested) => $nested->where('items.sku', 'like', "%{$search}%")->orWhere('items.name', 'like', "%{$search}%")));

        $stockStatus = strtolower($status);
        if (in_array($stockStatus, ['aman', 'restock', 'menipis', 'kritis', 'habis'], true)) {
            $storeIdInt = (int) $storeId;
            $itemsQuery
                ->leftJoin('store_stocks as ss', function ($join) use ($storeIdInt): void {
                    $join->on('ss.item_id', '=', 'items.id')
                        ->where('ss.store_id', '=', $storeIdInt);
                })
                ->leftJoin('store_stock_standards as std', function ($join) use ($storeIdInt): void {
                    $join->on('std.item_id', '=', 'items.id')
                        ->where('std.store_id', '=', $storeIdInt);
                });

            $qtySql = 'COALESCE(ss.quantity, 0)';
            $minSql = 'COALESCE(std.min_quantity, items.min_stock, 0)';
            $targetSql = "COALESCE(std.standard_quantity, items.target_stock, {$minSql})";

            $condition = match ($stockStatus) {
                'habis' => "{$qtySql} <= 0",
                'kritis' => "({$qtySql} <= 0 OR ({$minSql} > 0 AND {$qtySql} <= {$minSql}))",
                'restock', 'menipis' => "{$qtySql} > 0 AND NOT ({$minSql} > 0 AND {$qtySql} <= {$minSql}) AND {$targetSql} > 0 AND {$qtySql} < {$targetSql}",
                'aman' => "{$qtySql} > 0 AND NOT ({$minSql} > 0 AND {$qtySql} <= {$minSql}) AND ({$targetSql} <= 0 OR {$qtySql} >= {$targetSql})",
            };

            $itemsQuery->whereRaw($condition);
        }

        return Inertia::render('central/inventory/index', [
            'centralStore' => $centralStore ? ['id' => $centralStore->id, 'code' => $centralStore->code, 'name' => $centralStore->name] : null,
            'selectedStoreId' => $storeId,
            'items' => $itemsQuery->orderBy('items.name')->paginate(Paging::perPage($request))->withQueryString(),
            'categories' => ItemCategory::query()->orderBy('name')->get(['id', 'name']),
            'allItems' => Inertia::optional(fn () => Item::query()->where('is_active', true)
                ->with('unit:id,symbol')
                ->orderBy('name')
                ->get(['id', 'sku', 'name', 'unit_id', 'cost_price', 'min_stock', 'target_stock'])),
            'movements' => $paginatedTransactions,
            'suppliers' => Inertia::optional(fn () => Supplier::query()->where('is_active', true)->orderBy('name')->get(['id', 'code', 'name'])),
            'movementTypes' => collect([
                StockMovementType::STOCK_IN,
                StockMovementType::MANUAL_UPDATE,
                StockMovementType::ORDER_RECEIVED,
                StockMovementType::DISTRIBUTION_OUT,
                StockMovementType::OPENING_BALANCE,
                StockMovementType::CORRECTION,
                StockMovementType::OTHER,
            ])->map(fn ($type) => ['value' => $type->value, 'label' => $type->label()]),
            'filters' => [
                'search' => $search,
                'tab' => $tab,
                'category_id' => $categoryId ? (string) $categoryId : '',
                'status' => $status,
                'movement_type' => $movementType,
                'date_from' => $dateFrom,
                'date_to' => $dateTo,
            ],
        ]);
    }

    public function updateStock(UpdateStoreStockRequest $request, UpdateStoreStock $action): RedirectResponse
    {
        $store = Store::findOrFail($request->integer('store_id'));
        $item = Item::findOrFail($request->integer('item_id'));
        $type = StockMovementType::from($request->string('movement_type')->toString());
        $reason = $request->string('reason')->toString();
        $notes = $request->input('notes');
        $supplierId = $request->filled('supplier_id') ? $request->integer('supplier_id') : null;
        $quantity = (string) $request->input('quantity');

        $dateStr = Carbon::now()->format('Ymd');
        $countToday = StockBatch::query()->whereDate('created_at', Carbon::today())->count();
        $batchNumber = sprintf('STK-%s-%04d', $dateStr, $countToday + 1);

        $batch = StockBatch::create([
            'batch_number' => $batchNumber,
            'store_id' => $store->id,
            'movement_type' => $type,
            'reason' => $reason,
            'notes' => $notes,
            'supplier_id' => $supplierId,
            'created_by' => $request->user()?->id,
            'item_count' => 1,
            'total_quantity' => (int) $quantity,
        ]);

        $action->handle(
            $store,
            $item,
            $quantity,
            $type,
            $reason,
            $notes,
            increment: $type === StockMovementType::STOCK_IN,
            reference: $batch,
            actor: $request->user(),
            unitCost: $request->filled('unit_cost') ? (string) $request->input('unit_cost') : null,
            supplierId: $supplierId,
        );

        return back()->with('success', 'Stok resmi berhasil diperbarui.');
    }

    public function bulkStock(BulkAddStoreStockRequest $request, BulkAddStoreStock $action): RedirectResponse
    {
        $store = Store::findOrFail($request->integer('store_id'));
        $count = $action->handle($store, $request->validated(), $request->user());

        return back()->with('success', "Berhasil menambahkan stok secara kolektif untuk {$count} item di toko {$store->name}.");
    }

    public function updateStandard(UpdateStoreStockStandardRequest $request, UpdateStoreStockStandard $action): RedirectResponse
    {
        $action->handle(
            Store::findOrFail($request->integer('store_id')),
            Item::findOrFail($request->integer('item_id')),
            (string) $request->input('standard_quantity'),
            $request->has('min_quantity') ? (string) $request->input('min_quantity') : null,
        );

        return back()->with('success', 'Stok standar berhasil diperbarui.');
    }

    public function print(Request $request, InventoryStockReportService $service): HttpResponse
    {
        Gate::authorize('viewAny', StoreStock::class);
        $search = $request->string('search')->toString();
        $categoryId = $request->filled('category_id') ? (int) $request->input('category_id') : null;
        $status = $request->filled('status') ? (string) $request->input('status') : null;
        $report = $service->buildReportData(
            search: $search,
            actor: $request->user(),
            categoryId: $categoryId,
            statusFilter: $status,
        );

        return response()->view('pdf.inventory-stock', [
            'report' => $report,
            'print' => true,
        ]);
    }

    public function pdf(Request $request, InventoryStockReportService $service): HttpResponse
    {
        Gate::authorize('viewAny', StoreStock::class);
        $search = $request->string('search')->toString();
        $categoryId = $request->filled('category_id') ? (int) $request->input('category_id') : null;
        $status = $request->filled('status') ? (string) $request->input('status') : null;
        $report = $service->buildReportData(
            search: $search,
            actor: $request->user(),
            categoryId: $categoryId,
            statusFilter: $status,
        );

        return $service->downloadPdf($report);
    }

    public function excel(Request $request, InventoryStockReportService $service): StreamedResponse
    {
        Gate::authorize('viewAny', StoreStock::class);
        $search = $request->string('search')->toString();
        $categoryId = $request->filled('category_id') ? (int) $request->input('category_id') : null;
        $status = $request->filled('status') ? (string) $request->input('status') : null;
        $report = $service->buildReportData(
            search: $search,
            actor: $request->user(),
            categoryId: $categoryId,
            statusFilter: $status,
        );

        return $service->downloadExcel($report);
    }

    public function csv(Request $request, InventoryStockReportService $service): StreamedResponse
    {
        Gate::authorize('viewAny', StoreStock::class);
        $search = $request->string('search')->toString();
        $categoryId = $request->filled('category_id') ? (int) $request->input('category_id') : null;
        $status = $request->filled('status') ? (string) $request->input('status') : null;
        $report = $service->buildReportData(
            search: $search,
            actor: $request->user(),
            categoryId: $categoryId,
            statusFilter: $status,
        );

        return $service->downloadCsv($report);
    }
}
