<?php

namespace App\Services;

use App\Models\Item;
use App\Models\ItemCategory;
use App\Models\Store;
use App\Models\User;
use Illuminate\Http\Response as HttpResponse;
use Symfony\Component\HttpFoundation\StreamedResponse;

class InventoryStockReportService
{
    /**
     * Build rich, structured stock report data for central inventory.
     *
     * @return array<string, mixed>
     */
    public function buildReportData(
        ?int $storeId = null,
        ?string $search = null,
        ?User $actor = null,
        ?int $categoryId = null,
        ?string $statusFilter = null,
    ): array {
        $centralStore = null;

        if ($storeId) {
            $centralStore = Store::query()->where('is_active', true)->find($storeId);
        }

        if (! $centralStore) {
            $centralStore = Store::centralStore()
                ?? Store::query()->where('is_active', true)->orderBy('id')->first();
        }

        $resolvedStoreId = $centralStore?->id;
        $search = trim((string) $search);

        $query = Item::query()
            ->when($statusFilter === 'inactive', fn ($q) => $q->where('is_active', false), fn ($q) => $q->where('is_active', true))
            ->when($categoryId !== null, fn ($q) => $q->where('item_category_id', $categoryId))
            ->with([
                'category:id,name,code',
                'unit:id,name,symbol',
                'stocks' => fn ($q) => $q->where('store_id', $resolvedStoreId),
                'stockStandards' => fn ($q) => $q->where('store_id', $resolvedStoreId),
            ]);

        if ($search !== '') {
            $query->where(function ($nested) use ($search) {
                $nested->where('sku', 'like', "%{$search}%")
                    ->orWhere('name', 'like', "%{$search}%");
            });
        }

        $items = $query->orderBy('name')->get();

        $rows = [];
        $totalPhysicalQty = 0;
        $totalValuation = 0;
        $countHabis = 0;
        $countKritis = 0;
        $countMenipis = 0;
        $countAman = 0;

        foreach ($items as $index => $item) {
            $stock = $item->stocks->first();
            $standard = $item->stockStandards->first();

            $currentQty = (int) ($stock ? $stock->quantity : 0);
            $unitCost = (int) ($stock ? $stock->average_unit_cost : ($item->cost_price ?? 0));
            $itemTotalValue = (int) ($stock ? $stock->total_value : ($currentQty * $unitCost));

            // Standards & thresholds
            $minStock = $standard && $standard->min_quantity !== null
                ? (int) $standard->min_quantity
                : (int) ($item->min_stock ?? 0);

            $targetStock = $standard
                ? (int) $standard->standard_quantity
                : (int) ($item->target_stock ?? $minStock);

            $standardQty = (int) ($standard ? $standard->standard_quantity : 0);

            // Stock Status
            if ($currentQty <= 0) {
                $status = 'HABIS';
                $statusLabel = 'Stok Habis';
                $statusBadge = 'danger';
                $excelBg = 'FFFEE2E2';
                $excelFg = 'FF991B1B';
            } elseif ($minStock > 0 && $currentQty <= $minStock) {
                $status = 'KRITIS';
                $statusLabel = 'Stok Kritis';
                $statusBadge = 'critical';
                $excelBg = 'FFFEF3C7';
                $excelFg = 'FF92400E';
            } elseif (($targetStock > 0 && $currentQty < $targetStock) || ($standardQty > 0 && $currentQty < $standardQty)) {
                $status = 'MENIPIS';
                $statusLabel = 'Di Bawah Standar';
                $statusBadge = 'warning';
                $excelBg = 'FFFEF9C3';
                $excelFg = 'FF854D0E';
            } else {
                $status = 'AMAN';
                $statusLabel = 'Stok Aman';
                $statusBadge = 'success';
                $excelBg = 'FFDCFCE7';
                $excelFg = 'FF166534';
            }

            if ($statusFilter !== null && $statusFilter !== '') {
                $matchesStatus = match (strtolower($statusFilter)) {
                    'habis' => $status === 'HABIS',
                    'kritis' => in_array($status, ['KRITIS', 'HABIS'], true),
                    'restock', 'menipis' => $status === 'MENIPIS',
                    'aman' => $status === 'AMAN',
                    'active', 'inactive' => true,
                    default => true,
                };
                if (! $matchesStatus) {
                    continue;
                }
            }

            match ($status) {
                'HABIS' => $countHabis++,
                'KRITIS' => $countKritis++,
                'MENIPIS' => $countMenipis++,
                default => $countAman++,
            };
            $totalPhysicalQty += $currentQty;
            $totalValuation += $itemTotalValue;

            $rows[] = [
                'no' => count($rows) + 1,
                'id' => $item->id,
                'sku' => $item->sku,
                'name' => $item->name,
                'category_name' => $item->category ? $item->category->name : 'Tanpa Kategori',
                'category_code' => $item->category ? $item->category->code : '—',
                'unit_symbol' => $item->unit ? $item->unit->symbol : 'pcs',
                'current_quantity' => $currentQty,
                'min_stock' => $minStock,
                'target_stock' => $targetStock,
                'standard_quantity' => $standardQty,
                'unit_cost' => $unitCost,
                'total_value' => $itemTotalValue,
                'status' => $status,
                'status_label' => $statusLabel,
                'status_badge' => $statusBadge,
                'excel_bg' => $excelBg,
                'excel_fg' => $excelFg,
            ];
        }

        $now = now()->timezone('Asia/Jakarta');
        $category = $categoryId !== null ? ItemCategory::query()->find($categoryId) : null;
        $storeCode = $centralStore ? $centralStore->code : 'HO-JKT';
        $storeName = $centralStore ? $centralStore->name : 'Gudang Pusat (Head Office Jakarta)';
        $actorName = $actor ? $actor->name : 'Staff Inventory';

        return [
            'title' => 'Laporan Data Stok Fisik & Valuasi Aset',
            'subtitle' => 'Inventaris Gudang Pusat · Tulola',
            'store' => [
                'id' => $centralStore?->id,
                'code' => $storeCode,
                'name' => $storeName,
            ],
            'generated_at' => $now->format('d/m/Y H:i').' WIB',
            'generated_date' => $now->format('d F Y'),
            'generated_by' => $actorName,
            'search_query' => $search,
            'context' => [
                'Lokasi' => $storeCode.' — '.$storeName,
                'Kategori Barang' => $category ? $category->code.' — '.$category->name : 'Semua Kategori',
                'Status Barang' => match (strtolower((string) $statusFilter)) {
                    'habis' => 'Stok Habis',
                    'kritis' => 'Stok Kritis / Habis',
                    'restock', 'menipis' => 'Perlu Restock',
                    'aman' => 'Stok Aman',
                    'inactive' => 'Nonaktif',
                    default => 'Aktif',
                },
                'Pencarian' => $search !== '' ? $search : 'Semua Barang',
            ],
            'summary' => [
                'total_items' => count($rows),
                'total_physical_qty' => $totalPhysicalQty,
                'total_valuation' => $totalValuation,
                'count_habis' => $countHabis,
                'count_kritis' => $countKritis,
                'count_menipis' => $countMenipis,
                'count_aman' => $countAman,
            ],
            'rows' => $rows,
            'signatures' => [
                'Dibuat Oleh' => $actorName,
                'Diperiksa Oleh' => 'Kepala Bagian Logistik',
                'Disetujui Oleh' => 'Purchasing Manager',
            ],
        ];
    }

    /**
     * Generate and download PDF using Dompdf from the Blade template.
     *
     * @param  array<string, mixed>  $report
     */
    public function downloadPdf(array $report): HttpResponse
    {
        $filename = 'laporan-stok-tulola-'.now()->format('Ymd-His').'.pdf';

        return response(app(PdfDocument::class)->render('pdf.inventory-stock', ['report' => $report]), 200, [
            'Content-Type' => 'application/pdf',
            'Content-Disposition' => 'attachment; filename="'.$filename.'"',
        ]);
    }

    /**
     * Export rich, professionally formatted Excel (.xlsx) using PhpSpreadsheet.
     *
     * @param  array<string, mixed>  $report
     */
    public function downloadExcel(array $report): StreamedResponse
    {
        $columns = [
            ['key' => 'no', 'label' => 'No', 'format' => 'integer', 'align' => 'center'],
            ['key' => 'sku', 'label' => 'SKU', 'format' => 'text', 'align' => 'left'],
            ['key' => 'name', 'label' => 'Nama Barang', 'format' => 'text', 'align' => 'left'],
            ['key' => 'category_name', 'label' => 'Kategori', 'format' => 'text', 'align' => 'left'],
            ['key' => 'unit_symbol', 'label' => 'Satuan', 'format' => 'text', 'align' => 'center', 'width' => 10],
            ['key' => 'current_quantity', 'label' => 'Stok Fisik', 'format' => 'quantity', 'align' => 'right'],
            ['key' => 'min_stock', 'label' => 'Min', 'format' => 'quantity', 'align' => 'right', 'width' => 10],
            ['key' => 'target_stock', 'label' => 'Target', 'format' => 'quantity', 'align' => 'right', 'width' => 10],
            ['key' => 'standard_quantity', 'label' => 'Standar Toko', 'format' => 'quantity', 'align' => 'right'],
            ['key' => 'unit_cost', 'label' => 'HPP', 'format' => 'currency', 'align' => 'right'],
            ['key' => 'total_value', 'label' => 'Total Valuasi', 'format' => 'currency', 'align' => 'right'],
            ['key' => 'status_label', 'label' => 'Status', 'format' => 'text', 'align' => 'left'],
        ];
        $summary = $report['summary'];
        $document = array_merge($report, [
            'sheet_name' => 'Stok Inventory',
            'columns' => $columns,
            'summary' => [
                ['label' => 'Total SKU Barang', 'value' => $summary['total_items'], 'format' => 'integer'],
                ['label' => 'Total Stok Fisik', 'value' => $summary['total_physical_qty'], 'format' => 'quantity'],
                ['label' => 'Total Valuasi', 'value' => $summary['total_valuation'], 'format' => 'currency'],
                ['label' => 'Stok Aman', 'value' => $summary['count_aman'], 'format' => 'integer'],
                ['label' => 'Di Bawah Standar', 'value' => $summary['count_menipis'], 'format' => 'integer'],
                ['label' => 'Stok Kritis / Habis', 'value' => $summary['count_kritis'] + $summary['count_habis'], 'format' => 'integer'],
            ],
        ]);

        return app(ExcelDocument::class)->download($document, 'laporan-stok-tulola-'.now()->format('Ymd-His').'.xlsx');
    }

    /**
     * Export clean, standardized UTF-8 CSV with BOM for high compatibility with Excel and third-party tools.
     *
     * @param  array<string, mixed>  $report
     */
    public function downloadCsv(array $report): StreamedResponse
    {
        $filename = 'laporan-stok-tulola-'.now()->format('Ymd-His').'.csv';

        return response()->streamDownload(function () use ($report): void {
            $out = fopen('php://output', 'w');
            if ($out === false) {
                return;
            }

            // Write UTF-8 BOM so Excel opens special characters correctly
            fwrite($out, "\xEF\xBB\xBF");

            // CSV Header Row
            fputcsv($out, [
                'No',
                'SKU',
                'Nama Barang',
                'Kategori',
                'Satuan',
                'Stok Fisik',
                'Min. Stok',
                'Target Stok',
                'Standar Toko',
                'Harga Pokok (HPP IDR)',
                'Total Valuasi Aset (IDR)',
                'Status Stok',
            ]);

            foreach ($report['rows'] as $row) {
                fputcsv($out, [
                    $row['no'],
                    $row['sku'],
                    $row['name'],
                    $row['category_name'],
                    $row['unit_symbol'],
                    $row['current_quantity'],
                    $row['min_stock'],
                    $row['target_stock'],
                    $row['standard_quantity'],
                    $row['unit_cost'],
                    $row['total_value'],
                    $row['status_label'],
                ]);
            }

            // Summary row at bottom
            fputcsv($out, [
                'TOTAL',
                '',
                count($report['rows']).' SKU',
                '',
                '',
                $report['summary']['total_physical_qty'],
                '',
                '',
                '',
                '',
                $report['summary']['total_valuation'],
                '',
            ]);

            fclose($out);
        }, $filename, [
            'Content-Type' => 'text/csv; charset=UTF-8',
            'Content-Disposition' => 'attachment; filename="'.$filename.'"',
        ]);
    }
}
