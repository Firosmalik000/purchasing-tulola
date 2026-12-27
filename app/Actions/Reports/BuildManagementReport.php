<?php

namespace App\Actions\Reports;

use App\Enums\ManagementReportType;
use App\Enums\PurchaseOrderStatus;
use App\Enums\PurchaseRequestItemType;
use App\Enums\PurchaseRequestStatus;
use App\Models\ItemCategory;
use App\Models\PurchaseOrder;
use App\Models\PurchaseOrderItem;
use App\Models\PurchaseOrderRequestItem;
use App\Models\PurchaseRequest;
use App\Models\PurchaseRequestItem;
use App\Models\ReceiptItem;
use App\Models\StockMovement;
use App\Models\Store;
use App\Models\StoreStock;
use App\Models\StoreStockStandard;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Support\Carbon;
use Illuminate\Support\Collection;

class BuildManagementReport
{
    /**
     * @param  array{report: string, date_from: string, date_to: string, store_id: int|null, category_id: int|null, order_id: int|null}  $filters
     * @return array<string, mixed>
     */
    public function handle(array $filters): array
    {
        $type = ManagementReportType::from($filters['report']);
        $content = match ($type) {
            ManagementReportType::PURCHASING_REQUEST => $this->purchasingRequest($filters),
            ManagementReportType::REQUEST_BY_STORE => $this->requestByStore($filters),
            ManagementReportType::ORDER => $this->orders($filters),
            ManagementReportType::OUTSTANDING_ORDER => $this->outstandingOrders($filters),
            ManagementReportType::RECEIVED_ORDER => $this->receivedOrders($filters),
            ManagementReportType::STOCK_BY_STORE => $this->stockByStore($filters),
            ManagementReportType::STOCK_VS_STANDARD => $this->stockVsStandard($filters),
            ManagementReportType::STOCK_UPDATE_HISTORY => $this->stockHistory($filters),
            ManagementReportType::SPECIAL_REQUEST => $this->specialRequests($filters),
        };

        $store = $filters['store_id'] ? Store::query()->findOrFail($filters['store_id']) : null;
        $category = $filters['category_id'] ? ItemCategory::query()->findOrFail($filters['category_id']) : null;

        return [
            'type' => $type->value,
            'title' => $type->label(),
            'description' => $type->description(),
            'is_snapshot' => $type->isSnapshot(),
            'period_label' => $type->periodLabel(),
            'period' => $type->isSnapshot() ? 'Posisi '.now()->format('d/m/Y H:i') : $this->date($filters['date_from']).' - '.$this->date($filters['date_to']),
            'generated_at' => now()->timezone('Asia/Jakarta')->format('d/m/Y H:i').' WIB',
            'generated_by' => auth()->user()->name ?? 'Sistem',
            'filters' => $filters,
            'columns' => $content['columns'],
            'rows' => $content['rows'],
            'summary' => $content['summary'] ?? [],
            'context' => array_merge([
                'Dasar Periode' => $type->periodLabel(),
                'Cakupan Toko' => $store ? $store->code.' — '.$store->name : 'Semua Toko',
                'Kategori Barang' => $category ? $category->code.' — '.$category->name : 'Semua Kategori',
            ], $content['context'] ?? []),
            'signatures' => $content['signatures'] ?? [],
        ];
    }

    /** @return array{key: string, label: string, format: string, align: string} */
    private function column(string $key, string $label, string $format = 'text', string $align = 'left'): array
    {
        return compact('key', 'label', 'format', 'align');
    }

    /**
     * @param Builder<*> $query
     * @param  array<string, mixed>  $filters
     */
    private function dateRange(Builder $query, string $column, array $filters): void
    {
        $query->whereDate($column, '>=', $filters['date_from'])->whereDate($column, '<=', $filters['date_to']);
    }

    /**
     * @param  array<string, mixed>  $filters
     * @return array<string, mixed>
     */
    private function purchasingRequest(array $filters): array
    {
        $query = PurchaseOrder::query()
            ->where('status', '!=', PurchaseOrderStatus::CANCELLED)
            ->with([
                'creator:id,name',
                'items.item:id,sku,name,item_category_id,min_stock,target_stock',
                'items.unit:id,symbol',
                'items.allocations.purchaseRequestItem.purchaseRequest.store:id,code,name',
                'items.allocations.purchaseRequestItem.purchaseRequest.requester:id,name',
            ]);
        $this->dateRange($query, 'order_date', $filters);
        $query->when($filters['order_id'], fn ($orders, $id) => $orders->whereKey($id));
        $query->when($filters['store_id'], function ($orders, $storeId) {
            $orders->whereHas('items.allocations.purchaseRequestItem.purchaseRequest', fn ($requests) => $requests->where('store_id', $storeId));
        });
        $query->when($filters['category_id'], function ($orders, $categoryId) {
            $orders->whereHas('items.item', fn ($items) => $items->where('item_category_id', $categoryId));
        });

        $orders = $query->latest('order_date')->latest('id')->get();

        $lines = $orders->flatMap->items;

        if ($filters['category_id']) {
            $lines = $lines->filter(fn (PurchaseOrderItem $line) => $line->item?->item_category_id == $filters['category_id']);
        }

        if ($filters['store_id']) {
            $lines = $lines->filter(fn (PurchaseOrderItem $line) => $line->allocations->contains(
                fn ($allocation) => $allocation->purchaseRequestItem?->purchaseRequest?->store_id == $filters['store_id']
            ));
        }

        $orders = $orders->whereIn('id', $lines->pluck('purchase_order_id'));

        // Group lines by item identity across all orders in the period
        $grouped = $lines->groupBy(function (PurchaseOrderItem $line) {
            return $line->item_id ? 'item_'.$line->item_id : 'special_'.($line->name ?? $line->id);
        });

        $centralStore = Store::centralStore() ?? Store::query()->where('code', 'HO-JKT')->first();
        $centralStocks = $centralStore
            ? StoreStock::query()->where('store_id', $centralStore->id)->pluck('quantity', 'item_id')
            : collect();
        $centralStandards = $centralStore
            ? StoreStockStandard::query()->where('store_id', $centralStore->id)->pluck('standard_quantity', 'item_id')
            : collect();

        $rows = $grouped->values()->map(function (Collection $groupLines, int $index) use ($filters, $centralStocks, $centralStandards): array {
            /** @var PurchaseOrderItem $firstLine */
            $firstLine = $groupLines->first();

            /** @var Collection<int, PurchaseOrderRequestItem> $allocations */
            $allocations = $groupLines->flatMap->allocations;

            if ($filters['store_id']) {
                $allocations = $allocations->filter(
                    fn ($allocation) => $allocation->purchaseRequestItem?->purchaseRequest?->store_id == $filters['store_id']
                );
            }

            $quantity = $filters['store_id'] && $allocations->isNotEmpty()
                ? $allocations->sum('allocated_quantity')
                : $groupLines->sum('quantity');

            if ($firstLine->item_type === PurchaseRequestItemType::SPECIAL || ! $firstLine->item_id) {
                $stock = '-';
                $standard = '-';
            } else {
                $stock = (int) $centralStocks->get($firstLine->item_id, 0);

                $hoStandard = (int) ($centralStandards->get($firstLine->item_id) ?? 0);
                $masterStandard = (int) ($firstLine->item->target_stock ?? $firstLine->item->min_stock ?? 0);

                $configuredStandard = $hoStandard > 0 ? $hoStandard : $masterStandard;

                $standard = $configuredStandard > 0
                    ? $configuredStandard
                    : ($stock + (int) $quantity);
            }

            $remarks = $allocations->groupBy(fn ($allocation) => $allocation->purchaseRequestItem->purchaseRequest->store->code)
                ->map(fn (Collection $entries, string $code) => $code.' '.$this->quantity($entries->sum('allocated_quantity')))
                ->values()->implode(', ');

            return [
                'no' => $index + 1,
                'item' => data_get($firstLine, 'item.name', $firstLine->name ?? '—'),
                'stock' => $stock,
                'standard_stock' => $standard,
                'quantity' => (int) $quantity,
                'remarks' => $remarks ?: '—',
            ];
        })->all();

        $allocations = $lines->flatMap->allocations;
        if ($filters['store_id']) {
            $allocations = $allocations->filter(
                fn ($allocation) => $allocation->purchaseRequestItem?->purchaseRequest?->store_id == $filters['store_id']
            );
        }
        $allRequests = $allocations->map->purchaseRequestItem->map->purchaseRequest->filter()->unique('id');
        $allTypes = $lines->pluck('item_type')->unique()->map(fn ($type) => $type === PurchaseRequestItemType::STOCK ? 'Stok Reguler' : 'Khusus')->implode(', ');
        $requesterNames = $allRequests->pluck('requester.name')->filter()->unique();
        $selectedStore = $filters['store_id'] ? Store::query()->where('id', $filters['store_id'])->firstOrFail() : null;
        $storeScope = $selectedStore ? $selectedStore->code.' — '.$selectedStore->name : 'Semua Toko';

        $context = [
            'Periode' => $this->date($filters['date_from']).' - '.$this->date($filters['date_to']),
            'Cakupan Toko' => $storeScope,
            'Toko Bertransaksi' => $allRequests->pluck('store_id')->unique()->count().' toko',
            'Dokumen Sumber' => $orders->count().' PO · '.$allRequests->count().' PR',
            'Jenis Barang' => $allTypes ?: '—',
        ];

        $signatures = [
            'Requested By' => $selectedStore ? ($requesterNames->implode(', ') ?: '—') : 'Tim Toko',
            'Checked By' => $orders->pluck('creator.name')->filter()->unique()->implode(', ') ?: 'Purchasing',
            'Approved By' => 'Management',
        ];

        return [
            'columns' => $this->purchasingRequestColumns(),
            'rows' => $rows,
            'summary' => [
                ['label' => 'Total Item Terdistribusi', 'value' => (string) count($rows), 'format' => 'integer'],
                ['label' => 'Total Qty Terdistribusi', 'value' => $this->quantity(collect($rows)->sum('quantity')), 'format' => 'quantity'],
            ],
            'context' => $context,
            'signatures' => $signatures,
        ];
    }

    /** @return list<array{key: string, label: string, format: string, align: string}> */
    private function purchasingRequestColumns(): array
    {
        return [
            $this->column('no', 'No', 'integer', 'center'),
            $this->column('item', 'Barang'),
            $this->column('stock', 'Stok Pusat Saat Ini', 'quantity', 'right'),
            $this->column('standard_stock', 'Standar Stok Pusat', 'quantity', 'right'),
            $this->column('quantity', 'Total Qty', 'quantity', 'right'),
            $this->column('remarks', 'Distribusi per Toko'),
        ];
    }

    /**
     * @param  array<string, mixed>  $filters
     * @return array<string, mixed>
     */
    private function requestByStore(array $filters): array
    {
        $matchingItems = fn ($items) => $items->when($filters['category_id'], fn ($lines, $id) => $lines->whereHas('item', fn ($products) => $products->where('item_category_id', $id)));
        $query = PurchaseRequest::query()->with(['store:id,code,name', 'items' => $matchingItems])
            ->whereNotIn('status', [PurchaseRequestStatus::DRAFT, PurchaseRequestStatus::CANCELLED]);
        $this->dateRange($query, 'created_at', $filters);
        $query->when($filters['store_id'], fn ($requests, $id) => $requests->where('store_id', $id));
        $query->when($filters['category_id'], fn ($requests) => $requests->whereHas('items', $matchingItems));
        $groups = $query->get()->groupBy('store_id');
        $rows = $groups->map(function (Collection $requests): array {
            $items = $requests->flatMap->items;

            return ['store' => $requests->first()->store->code.' - '.$requests->first()->store->name, 'requests' => $requests->count(), 'lines' => $items->count(), 'requested' => $this->quantity($items->sum('requested_quantity')), 'approved' => $this->quantity($items->sum(fn ($item) => $item->approved_quantity ?? 0))];
        })->values()->all();

        return ['columns' => [$this->column('store', 'Toko'), $this->column('requests', 'Permintaan', 'integer', 'right'), $this->column('lines', 'Permintaan Item', 'integer', 'right'), $this->column('requested', 'Qty Diminta', 'quantity', 'right'), $this->column('approved', 'Qty Disetujui', 'quantity', 'right')], 'rows' => $rows];
    }

    /**
     * @param  array<string, mixed>  $filters
     * @return array<string, mixed>
     */
    private function orders(array $filters): array
    {
        $matchingLines = fn ($lines) => $this->applyOrderLineFilters($lines, $filters);
        $query = PurchaseOrder::query()->with([
            'purchaseRequest.store:id,code,name',
            'items' => fn ($lines) => $this->applyOrderLineFilters($lines->getQuery(), $filters),
            'items.allocations.purchaseRequestItem.purchaseRequest.store:id,code,name',
        ]);
        $this->dateRange($query, 'order_date', $filters);
        $query->when($filters['order_id'], fn ($orders, $id) => $orders->whereKey($id));
        if ($filters['store_id'] || $filters['category_id']) {
            $query->whereHas('items', $matchingLines);
        }
        $rows = $query->latest('order_date')->get()->map(function (PurchaseOrder $order) use ($filters): array {
            $requests = $order->items->flatMap->allocations->map->purchaseRequestItem->map->purchaseRequest->filter();
            if ($requests->isEmpty() && $order->purchaseRequest) {
                $requests = collect([$order->purchaseRequest]);
            }
            if ($filters['store_id']) {
                $requests = $requests->where('store_id', $filters['store_id']);
            }
            $requests = $requests->unique('id');

            return ['date' => $order->order_date->format('d/m/Y'), 'number' => $order->number, 'request' => $requests->pluck('number')->implode(', ') ?: 'Data lama', 'store' => $requests->pluck('store.code')->unique()->implode(', ') ?: '—', 'status' => $order->status->label(), 'items' => $order->items->count()];
        })->all();

        return ['columns' => [$this->column('date', 'Tanggal'), $this->column('number', 'No. Order'), $this->column('request', 'No. Request'), $this->column('store', 'Toko'), $this->column('status', 'Status'), $this->column('items', 'Baris', 'integer', 'right')], 'rows' => $rows];
    }

    /**
     * @param  array<string, mixed>  $filters
     * @return array<string, mixed>
     */
    private function outstandingOrders(array $filters): array
    {
        $query = PurchaseOrderItem::query()->with(['purchaseOrder:id,number,order_date,expected_date,status', 'item:id,name,item_category_id', 'unit:id,symbol'])->withSum('receiptItems as received_quantity', 'received_quantity')
            ->whereHas('purchaseOrder', fn ($orders) => $orders->whereNotIn('status', [PurchaseOrderStatus::DRAFT, PurchaseOrderStatus::CANCELLED]));
        $this->orderDateRange($query, $filters);
        $this->applyOrderLineFilters($query, $filters);
        $query->with(['allocations.purchaseRequestItem.purchaseRequest', 'receiptItems.receipt']);
        $rows = $query->get()->map(function ($line) use ($filters): array {
            $ordered = $line->quantity;
            $received = $line->received_quantity ?? 0;
            if ($filters['store_id']) {
                if ($line->allocations->isNotEmpty()) {
                    $ordered = $line->allocations->filter(fn ($allocation) => $allocation->purchaseRequestItem->purchaseRequest->store_id == $filters['store_id'])->sum('allocated_quantity');
                }
                $received = $line->receiptItems->filter(fn ($receiptItem) => $receiptItem->receipt->store_id == $filters['store_id'])->sum('received_quantity');
            }

            return ['order' => $line->purchaseOrder->number, 'order_date' => $line->purchaseOrder->order_date->format('d/m/Y'), 'expected' => $line->purchaseOrder->expected_date?->format('d/m/Y') ?? '—', 'item' => data_get($line, 'item.name', $line->name ?? '—'), 'ordered' => (int) $ordered, 'received' => $this->quantity($received), 'outstanding' => $this->quantity($ordered - $received), 'unit' => $line->unit->symbol];
        })->filter(fn ($row) => (int) $row['outstanding'] > 0)->values()->all();

        return ['columns' => [$this->column('order', 'No. Order'), $this->column('order_date', 'Tanggal'), $this->column('expected', 'Target'), $this->column('item', 'Item'), $this->column('ordered', 'Dikirim', 'quantity', 'right'), $this->column('received', 'Diterima', 'quantity', 'right'), $this->column('outstanding', 'Outstanding', 'quantity', 'right'), $this->column('unit', 'Unit')], 'rows' => $rows];
    }

    /**
     * @param  array<string, mixed>  $filters
     * @return array<string, mixed>
     */
    private function receivedOrders(array $filters): array
    {
        $query = ReceiptItem::query()->with(['receipt:id,number,purchase_order_id,store_id,received_at,received_by', 'receipt.store:id,code,name', 'receipt.receiver:id,name', 'receipt.purchaseOrder:id,number', 'purchaseOrderItem.item:id,name,item_category_id', 'purchaseOrderItem.unit:id,symbol']);
        $query->whereHas('receipt', fn ($receipts) => $this->dateRange($receipts, 'received_at', $filters));
        $query->when($filters['order_id'], fn ($items, $id) => $items->whereHas('receipt', fn ($receipts) => $receipts->where('purchase_order_id', $id)));
        $query->when($filters['store_id'], fn ($items, $id) => $items->whereHas('receipt', fn ($receipts) => $receipts->where('store_id', $id)));
        $query->when($filters['category_id'], fn ($items, $id) => $items->whereHas('purchaseOrderItem.item', fn ($products) => $products->where('item_category_id', $id)));
        $rows = $query->latest()->get()->map(fn ($line) => ['received_at' => $line->receipt->received_at->format('d/m/Y H:i'), 'receipt' => $line->receipt->number, 'order' => $line->receipt->purchaseOrder->number, 'store' => $line->receipt->store->code, 'item' => data_get($line, 'purchaseOrderItem.item.name', $line->purchaseOrderItem->name ?? '—'), 'quantity' => $line->received_quantity, 'unit' => $line->purchaseOrderItem->unit->symbol, 'receiver' => $line->receipt->receiver->name])->all();

        return ['columns' => [$this->column('received_at', 'Diterima'), $this->column('receipt', 'No. Penerimaan'), $this->column('order', 'No. Pesanan'), $this->column('store', 'Toko'), $this->column('item', 'Item'), $this->column('quantity', 'Qty', 'quantity', 'right'), $this->column('unit', 'Unit'), $this->column('receiver', 'Penerima')], 'rows' => $rows];
    }

    /**
     * @param  array<string, mixed>  $filters
     * @return array<string, mixed>
     */
    private function stockByStore(array $filters): array
    {
        $query = StoreStock::query()->with(['store:id,code,name', 'item:id,sku,name,item_category_id,unit_id', 'item.category:id,name', 'item.unit:id,symbol']);
        $this->applyStockFilters($query, $filters);
        $rows = $query->get()->sortBy(fn ($stock) => $stock->store->code.$stock->item->name)->map(fn ($stock) => ['store' => $stock->store->code.' - '.$stock->store->name, 'sku' => $stock->item->sku, 'item' => $stock->item->name, 'category' => $stock->item->category->name, 'quantity' => $stock->quantity, 'unit' => $stock->item->unit->symbol, 'average_cost' => $stock->average_unit_cost, 'total_value' => $stock->total_value])->values()->all();

        return ['columns' => [$this->column('store', 'Toko'), $this->column('sku', 'SKU'), $this->column('item', 'Item'), $this->column('category', 'Kategori'), $this->column('quantity', 'Stok', 'quantity', 'right'), $this->column('unit', 'Unit'), $this->column('average_cost', 'Harga Rata-rata', 'currency', 'right'), $this->column('total_value', 'Total Nilai', 'currency', 'right')], 'rows' => $rows, 'summary' => [['label' => 'Total Nilai Stok', 'value' => $this->money(collect($rows)->sum('total_value')), 'format' => 'currency']]];
    }

    /**
     * @param  array<string, mixed>  $filters
     * @return array<string, mixed>
     */
    private function stockVsStandard(array $filters): array
    {
        $query = StoreStockStandard::query()->with(['store:id,code,name', 'item:id,sku,name,item_category_id,unit_id', 'item.unit:id,symbol']);
        $this->applyStockFilters($query, $filters);
        $standards = $query->get();
        $stocks = $standards->isEmpty()
            ? collect()
            : StoreStock::query()
                ->whereIn('store_id', $standards->pluck('store_id')->unique()->all())
                ->whereIn('item_id', $standards->pluck('item_id')->unique()->all())
                ->get(['store_id', 'item_id', 'quantity'])
                ->keyBy(fn ($stock) => $stock->store_id.'-'.$stock->item_id);
        $rows = $standards->map(function ($standard) use ($stocks): array {
            $stock = (int) data_get($stocks->get($standard->store_id.'-'.$standard->item_id), 'quantity', 0);
            $target = $standard->standard_quantity;
            $difference = $stock - $target;

            return ['store' => $standard->store->code.' - '.$standard->store->name, 'sku' => $standard->item->sku, 'item' => $standard->item->name, 'stock' => $this->quantity($stock), 'standard' => $standard->standard_quantity, 'difference' => $this->quantity($difference), 'status' => $difference < 0 ? 'Di bawah standar' : ($difference > 0 ? 'Di atas standar' : 'Sesuai'), 'unit' => $standard->item->unit->symbol];
        })->sortBy('store')->values()->all();

        return ['columns' => [$this->column('store', 'Toko'), $this->column('sku', 'SKU'), $this->column('item', 'Item'), $this->column('stock', 'Stok', 'quantity', 'right'), $this->column('standard', 'Standar', 'quantity', 'right'), $this->column('difference', 'Selisih', 'quantity', 'right'), $this->column('status', 'Status'), $this->column('unit', 'Unit')], 'rows' => $rows];
    }

    /**
     * @param  array<string, mixed>  $filters
     * @return array<string, mixed>
     */
    private function stockHistory(array $filters): array
    {
        $query = StockMovement::query()->with(['store:id,code,name', 'item:id,sku,name,item_category_id', 'creator:id,name', 'supplier:id,name']);
        $this->dateRange($query, 'created_at', $filters);
        $query->when($filters['store_id'], fn ($movements, $id) => $movements->where('store_id', $id));
        $query->when($filters['category_id'], fn ($movements, $id) => $movements->whereHas('item', fn ($items) => $items->where('item_category_id', $id)));
        $rows = $query->latest()->get()->map(fn ($movement) => ['date' => $movement->created_at->format('d/m/Y H:i'), 'store' => $movement->store->code, 'sku' => $movement->item->sku, 'item' => $movement->item->name, 'type' => $movement->movement_type->label(), 'previous' => $movement->previous_quantity, 'new' => $movement->new_quantity, 'difference' => $movement->quantity_difference, 'supplier' => data_get($movement, 'supplier.name', 'Internal / koreksi'), 'unit_cost' => $movement->unit_cost ?? 0, 'new_value' => $movement->new_value, 'reason' => $movement->reason, 'by' => data_get($movement, 'creator.name', 'Sistem')])->all();

        return ['columns' => [$this->column('date', 'Waktu'), $this->column('store', 'Toko'), $this->column('sku', 'SKU'), $this->column('item', 'Item'), $this->column('type', 'Tipe'), $this->column('previous', 'Sebelum', 'quantity', 'right'), $this->column('new', 'Sesudah', 'quantity', 'right'), $this->column('difference', 'Selisih', 'quantity', 'right'), $this->column('supplier', 'Supplier'), $this->column('unit_cost', 'Harga Satuan', 'currency', 'right'), $this->column('new_value', 'Nilai Akhir', 'currency', 'right'), $this->column('reason', 'Alasan'), $this->column('by', 'Oleh')], 'rows' => $rows];
    }

    /**
     * @param  array<string, mixed>  $filters
     * @return array<string, mixed>
     */
    private function specialRequests(array $filters): array
    {
        $query = PurchaseRequestItem::query()->with(['purchaseRequest.store:id,code,name', 'purchaseRequest.requester:id,name', 'unit:id,symbol'])->where('type', PurchaseRequestItemType::SPECIAL)->whereHas('purchaseRequest', fn ($requests) => $requests->whereNotIn('status', [PurchaseRequestStatus::DRAFT, PurchaseRequestStatus::CANCELLED]));
        $this->dateRange($query, 'created_at', $filters);
        $this->applyCategory($query, $filters);
        $query->when($filters['store_id'], fn ($items, $id) => $items->whereHas('purchaseRequest', fn ($requests) => $requests->where('store_id', $id)));
        $rows = $query->latest()->get()->map(fn ($line) => ['date' => $line->created_at->format('d/m/Y'), 'request' => $line->purchaseRequest->number, 'store' => $line->purchaseRequest->store->code, 'requisitioner' => $line->purchaseRequest->requester->name, 'item' => $line->name ?? '—', 'description' => $line->description ?? '—', 'requested' => $line->requested_quantity, 'approved' => $line->approved_quantity ?? '—', 'unit' => $line->unit->symbol, 'reason' => $line->reason ?? '—'])->all();

        return ['columns' => [$this->column('date', 'Tanggal'), $this->column('request', 'No. Permintaan'), $this->column('store', 'Toko'), $this->column('requisitioner', 'Pemohon'), $this->column('item', 'Item'), $this->column('description', 'Deskripsi'), $this->column('requested', 'Diminta', 'quantity', 'right'), $this->column('approved', 'Disetujui', 'quantity', 'right'), $this->column('unit', 'Unit'), $this->column('reason', 'Alasan')], 'rows' => $rows];
    }

    /**
     * @param Builder<*> $query
     * @param  array<string, mixed>  $filters
     */
    private function applyCategory(Builder $query, array $filters): void
    {
        $query->when($filters['category_id'], fn ($lines, $id) => $lines->whereHas('item', fn ($items) => $items->where('item_category_id', $id)));
    }

    /**
     * @param Builder<*> $query
     * @param  array<string, mixed>  $filters
     */
    private function applyStockFilters(Builder $query, array $filters): void
    {
        $query->when($filters['store_id'], fn ($stocks, $id) => $stocks->where('store_id', $id));
        $query->when($filters['category_id'], fn ($stocks, $id) => $stocks->whereHas('item', fn ($items) => $items->where('item_category_id', $id)));
    }

    /**
     * @param  Builder<PurchaseOrderItem>  $query
     * @param  array<string, mixed>  $filters
     */
    private function orderDateRange(Builder $query, array $filters): void
    {
        $query->whereHas('purchaseOrder', function ($orders) use ($filters): void {
            $this->dateRange($orders, 'order_date', $filters);
            $orders->when($filters['order_id'], fn ($query, $id) => $query->whereKey($id));
        });
    }

    /**
     * @param  Builder<PurchaseOrderItem>  $query
     * @param  array<string, mixed>  $filters
     */
    private function applyOrderLineFilters(Builder $query, array $filters): void
    {
        $this->applyCategory($query, $filters);
        $query->when($filters['store_id'], fn ($lines, $id) => $lines->where(function ($scope) use ($id): void {
            $scope->whereHas('allocations.purchaseRequestItem.purchaseRequest', fn ($requests) => $requests->where('store_id', $id))
                ->orWhere(fn ($legacy) => $legacy->whereDoesntHave('allocations')->whereHas('purchaseOrder.purchaseRequest', fn ($requests) => $requests->where('store_id', $id)));
        }));
    }

    private function quantity(mixed $value): string
    {
        return (string) (int) $value;
    }

    private function money(mixed $value): string
    {
        return (string) (int) $value;
    }

    private function date(string $value): string
    {
        return Carbon::parse($value)->format('d/m/Y');
    }
}
