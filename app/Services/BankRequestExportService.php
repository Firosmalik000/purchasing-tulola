<?php

namespace App\Services;

use App\Models\PurchaseRequestItem;
use App\Models\Store;
use App\Models\User;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Support\Carbon;
use Symfony\Component\HttpFoundation\StreamedResponse;

class BankRequestExportService
{
    /**
     * Export the filtered bank request snapshot using the shared workbook format.
     *
     * @param  Builder<PurchaseRequestItem>  $query
     * @param  array<string, mixed>  $filters
     */
    public function downloadExcel(Builder $query, array $filters, ?User $actor = null): StreamedResponse
    {
        $now = Carbon::now('Asia/Jakarta');
        $store = ! empty($filters['store_id']) ? Store::query()->whereKey($filters['store_id'])->first() : null;
        $from = ! empty($filters['date_from']) ? Carbon::parse($filters['date_from'])->format('d/m/Y') : null;
        $to = ! empty($filters['date_to']) ? Carbon::parse($filters['date_to'])->format('d/m/Y') : null;
        $period = match (true) {
            $from !== null && $to !== null => $from.' - '.$to,
            $from !== null => 'Mulai '.$from,
            $to !== null => 'Sampai '.$to,
            default => 'Semua Periode',
        };
        $rows = $query->get()->map(function (PurchaseRequestItem $item, int $index): array {
            return [
                'no' => $index + 1,
                'request' => $item->purchaseRequest->number ?? '—',
                'date' => $item->purchaseRequest?->created_at?->format('d/m/Y H:i') ?? '—',
                'required_date' => ($item->required_date ?? $item->purchaseRequest?->required_date)?->format('d/m/Y') ?? '—',
                'store_code' => $item->purchaseRequest?->store->code ?? '—',
                'store' => $item->purchaseRequest?->store->name ?? '—',
                'requester' => $item->purchaseRequest?->requester->name ?? '—',
                'name' => $item->name ?? '—',
                'description' => $item->description ?? '—',
                'reason' => $item->reason ?? '—',
                'quantity' => (int) ($item->bank_quantity ?? $item->approved_quantity ?? $item->requested_quantity ?? 0),
                'unit' => $item->unit->symbol ?? 'pcs',
                'status' => $item->status?->label() ?? 'Bank Permintaan',
            ];
        })->all();
        $columns = [];
        foreach ([
            'no' => ['No', 'integer', 6],
            'request' => ['No. Permintaan (PR)', 'text', 24],
            'date' => ['Tanggal PR', 'text', 20],
            'required_date' => ['Target Dibutuhkan', 'text', 18],
            'store_code' => ['Kode Cabang', 'text', 12],
            'store' => ['Nama Toko / Cabang', 'text', 28],
            'requester' => ['Pemohon (PIC)', 'text', 24],
            'name' => ['Nama Barang', 'text', 32],
            'description' => ['Spesifikasi / Keterangan', 'text', 36],
            'reason' => ['Alasan Pengajuan', 'text', 32],
            'quantity' => ['Qty Dianggarkan', 'quantity', 16],
            'unit' => ['Satuan', 'text', 10],
            'status' => ['Status Item', 'text', 24],
        ] as $key => [$label, $format, $width]) {
            $columns[] = ['key' => $key, 'label' => $label, 'format' => $format, 'width' => $width, 'align' => $format === 'quantity' ? 'right' : 'left'];
        }
        $document = [
            'title' => 'Bank Permintaan',
            'sheet_name' => 'Bank Permintaan',
            'generated_at' => $now->format('d/m/Y H:i').' WIB',
            'generated_by' => $actor->name ?? 'Sistem',
            'period' => $period,
            'context' => [
                'Cakupan Toko' => $store ? $store->code.' — '.$store->name : 'Semua Toko',
                'Pencarian' => ! empty($filters['keyword']) ? (string) $filters['keyword'] : 'Semua Barang',
            ],
            'columns' => $columns,
            'rows' => $rows,
            'summary' => [
                ['label' => 'Total Item Permintaan', 'value' => count($rows), 'format' => 'integer'],
                ['label' => 'Total Kuantitas', 'value' => array_sum(array_column($rows, 'quantity')), 'format' => 'quantity'],
            ],
        ];

        return app(ExcelDocument::class)->download($document, 'bank-permintaan-tulola-'.$now->format('Ymd-His').'.xlsx');
    }

    /**
     * Export Bank Request items to a cleanly formatted UTF-8 CSV with professional header metadata.
     *
     * @param  Builder<PurchaseRequestItem>  $query
     * @param  array<string, mixed>  $filters
     */
    public function downloadCsv(Builder $query, array $filters, ?User $actor = null): StreamedResponse
    {
        $now = Carbon::now('Asia/Jakarta');
        $filename = 'bank-permintaan-tulola-'.$now->format('Ymd-His').'.csv';

        // Resolve store label if filtered
        $storeLabel = 'Semua Toko Cabang';
        if (! empty($filters['store_id'])) {
            $store = Store::query()->whereKey($filters['store_id'])->first(['id', 'code', 'name']);
            if ($store) {
                $storeLabel = "{$store->code} — {$store->name}";
            }
        }

        // Resolve period label
        $dateFromFormatted = ! empty($filters['date_from'])
            ? Carbon::parse($filters['date_from'])->format('d/m/Y')
            : null;
        $dateToFormatted = ! empty($filters['date_to'])
            ? Carbon::parse($filters['date_to'])->format('d/m/Y')
            : null;

        if ($dateFromFormatted && $dateToFormatted) {
            $periodLabel = "{$dateFromFormatted} s/d {$dateToFormatted}";
        } elseif ($dateFromFormatted) {
            $periodLabel = "Mulai {$dateFromFormatted}";
        } elseif ($dateToFormatted) {
            $periodLabel = "Sampai {$dateToFormatted}";
        } else {
            $periodLabel = 'Semua Periode (Tanpa Batas Tanggal)';
        }

        $keywordLabel = ! empty($filters['keyword']) ? (string) $filters['keyword'] : '—';
        $actorName = $actor ? $actor->name : 'Central Purchasing Staff';

        return response()->streamDownload(function () use (
            $query,
            $now,
            $storeLabel,
            $periodLabel,
            $keywordLabel,
            $actorName
        ): void {
            $out = fopen('php://output', 'w');
            if ($out === false) {
                return;
            }

            // Write UTF-8 BOM so Microsoft Excel (Windows & Mac) reads accents/characters cleanly
            fwrite($out, "\xEF\xBB\xBF");

            // 1. Professional Header Metadata Block
            fputcsv($out, ['LAPORAN DATA BANK PERMINTAAN BARANG (SPECIAL ORDER)']);
            fputcsv($out, ['Tulola — Central Purchasing System']);
            fputcsv($out, ['Waktu Unduh', $now->format('d/m/Y H:i:s').' WIB']);
            fputcsv($out, ['Diekspor Oleh', $actorName]);
            fputcsv($out, ['Filter Cabang / Toko', $storeLabel]);
            fputcsv($out, ['Filter Periode Pengajuan', $periodLabel]);
            fputcsv($out, ['Filter Kata Kunci', $keywordLabel]);
            fputcsv($out, []); // Blank separator row

            // 2. Data Table Column Headers
            fputcsv($out, [
                'No',
                'No. Permintaan (PR)',
                'Tanggal PR',
                'Target Dibutuhkan',
                'Kode Cabang',
                'Nama Toko / Cabang',
                'Pemohon (PIC)',
                'Nama Barang',
                'Spesifikasi / Keterangan',
                'Alasan Pengajuan',
                'Kuantitas Dianggarkan',
                'Satuan',
                'Status Item',
            ]);

            // 3. Data Rows Streamed via Cursor
            $index = 1;
            $totalQuantity = 0;

            /** @var PurchaseRequestItem $item */
            foreach ($query->cursor() as $item) {
                $qty = (int) ($item->bank_quantity ?? $item->approved_quantity ?? $item->requested_quantity ?? 0);
                $totalQuantity += $qty;

                $prCreatedAt = $item->purchaseRequest?->created_at
                    ? Carbon::parse($item->purchaseRequest->created_at)->format('d/m/Y H:i')
                    : '—';

                $requiredDate = $item->required_date
                    ? Carbon::parse($item->required_date)->format('d/m/Y')
                    : ($item->purchaseRequest?->required_date
                        ? Carbon::parse($item->purchaseRequest->required_date)->format('d/m/Y')
                        : '—');

                $statusLabel = $item->status?->label() ?? 'Bank Permintaan';

                fputcsv($out, [
                    $index++,
                    $item->purchaseRequest->number ?? '—',
                    $prCreatedAt,
                    $requiredDate,
                    $item->purchaseRequest->store->code ?? '—',
                    $item->purchaseRequest->store->name ?? '—',
                    $item->purchaseRequest->requester->name ?? '—',
                    $item->name ?? '—',
                    $item->description ? str_replace(["\r\n", "\r", "\n"], ' ', $item->description) : '—',
                    $item->reason ? str_replace(["\r\n", "\r", "\n"], ' ', $item->reason) : '—',
                    $qty,
                    $item->unit->symbol ?? 'pcs',
                    $statusLabel,
                ]);
            }

            // 4. Summary / Footer Row
            fputcsv($out, []); // Blank separator row
            fputcsv($out, [
                'TOTAL',
                ($index - 1).' Item Permintaan',
                '',
                '',
                '',
                '',
                '',
                '',
                '',
                'Total Kuantitas:',
                $totalQuantity,
                'Unit',
                '',
            ]);

            fclose($out);
        }, $filename, [
            'Content-Type' => 'text/csv; charset=UTF-8',
            'Content-Disposition' => 'attachment; filename="'.$filename.'"',
            'Cache-Control' => 'no-cache, no-store, must-revalidate',
            'Pragma' => 'no-cache',
            'Expires' => '0',
        ]);
    }
}
