<?php

namespace Tests\Feature;

use App\Services\ExcelDocument;
use PhpOffice\PhpSpreadsheet\Cell\Coordinate;
use PhpOffice\PhpSpreadsheet\Worksheet\PageSetup;
use Tests\TestCase;

class ExcelDocumentTest extends TestCase
{
    public function test_empty_workbook_has_zero_summary_and_filter_excludes_totals(): void
    {
        $workbook = app(ExcelDocument::class)->build($this->document([]));
        $sheet = $workbook->getActiveSheet();
        $range = Coordinate::rangeBoundaries($sheet->getAutoFilter()->getRange());
        $this->assertSame($range[0][1], $range[1][1]);
        $this->assertSame('Tidak ada data untuk filter ini.', $sheet->getCell([1, $range[1][1] + 1])->getValue());
        $this->assertSame(0, $sheet->getCell([3, $range[1][1] + 3])->getValue());
        foreach ($sheet->getCellCollection()->getCoordinates() as $coordinate) {
            $this->assertNotSame('f', $sheet->getCell($coordinate)->getDataType());
        }
        $workbook->disconnectWorksheets();
    }

    public function test_common_format_preserves_values_wraps_long_text_and_repeats_print_headers(): void
    {
        $name = str_repeat('Barang panjang dengan spesifikasi lengkap ', 12);
        $workbook = app(ExcelDocument::class)->build($this->document([['no' => 1, 'name' => $name, 'total_value' => 1000]]));
        $sheet = $workbook->getActiveSheet();
        $range = Coordinate::rangeBoundaries($sheet->getAutoFilter()->getRange());
        $first = $range[0][1] + 1;
        $this->assertSame($name, $sheet->getCell('B'.$first)->getValue());
        $this->assertSame(1000, $sheet->getCell('C'.$first)->getValue());
        $this->assertSame('"Rp "#,##0', $sheet->getStyle('C'.$first)->getNumberFormat()->getFormatCode());
        $this->assertTrue($sheet->getStyle('B'.$first)->getAlignment()->getWrapText());
        $this->assertGreaterThan(24, $sheet->getRowDimension($first)->getRowHeight());
        $this->assertFalse($sheet->getColumnDimension('B')->getAutoSize());
        $this->assertLessThanOrEqual(36, $sheet->getColumnDimension('B')->getWidth());
        $this->assertSame([1, $range[0][1]], $sheet->getPageSetup()->getRowsToRepeatAtTop());
        $this->assertTrue($sheet->getPageSetup()->getFitToPage());
        $this->assertSame(1, $sheet->getPageSetup()->getFitToWidth());
        $this->assertSame(0, $sheet->getPageSetup()->getFitToHeight());
        $this->assertSame(PageSetup::ORIENTATION_LANDSCAPE, $sheet->getPageSetup()->getOrientation());
        $this->assertSame(PageSetup::PAPERSIZE_A4, $sheet->getPageSetup()->getPaperSize());
        $this->assertNotSame('', $sheet->getPageSetup()->getPrintArea());
        $this->assertStringContainsString('PT. NAPAK TILAS SENI', $sheet->getHeaderFooter()->getOddHeader());
        $this->assertStringContainsString('Halaman &P / &N', $sheet->getHeaderFooter()->getOddFooter());
        $workbook->disconnectWorksheets();
    }

    /** @return array<string, mixed> */
    private function document(array $rows): array
    {
        return [
            'title' => 'Laporan Uji', 'generated_at' => '29/11/2026 11:00 WIB', 'generated_by' => 'Purchasing',
            'context' => ['Kategori Barang' => 'ATK', 'Status Barang' => 'Aktif'],
            'columns' => [
                ['key' => 'no', 'label' => 'No', 'format' => 'integer'],
                ['key' => 'name', 'label' => 'Nama Barang', 'format' => 'text'],
                ['key' => 'total_value', 'label' => 'Total Valuasi', 'format' => 'currency'],
            ],
            'rows' => $rows,
            'summary' => [['label' => 'Total Valuasi', 'value' => array_sum(array_column($rows, 'total_value')), 'format' => 'currency']],
        ];
    }
}
