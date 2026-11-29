<?php

namespace App\Services;

use PhpOffice\PhpSpreadsheet\Cell\Coordinate;
use PhpOffice\PhpSpreadsheet\Cell\DataType;
use PhpOffice\PhpSpreadsheet\Spreadsheet;
use PhpOffice\PhpSpreadsheet\Style\Alignment;
use PhpOffice\PhpSpreadsheet\Style\Border;
use PhpOffice\PhpSpreadsheet\Style\Fill;
use PhpOffice\PhpSpreadsheet\Worksheet\Drawing;
use PhpOffice\PhpSpreadsheet\Worksheet\PageSetup;
use PhpOffice\PhpSpreadsheet\Writer\Xlsx;
use Symfony\Component\HttpFoundation\StreamedResponse;

class ExcelDocument
{
    /** @param array<string, mixed> $document */
    public function download(array $document, string $filename): StreamedResponse
    {
        $workbook = $this->build($document);

        return response()->streamDownload(function () use ($workbook): void {
            (new Xlsx($workbook))->save('php://output');
            $workbook->disconnectWorksheets();
        }, $filename, [
            'Content-Type' => 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
            'Cache-Control' => 'no-cache, no-store, must-revalidate',
            'Pragma' => 'no-cache',
            'Expires' => '0',
        ]);
    }

    /** @param array<string, mixed> $document */
    public function build(array $document): Spreadsheet
    {
        $workbook = new Spreadsheet;
        $workbook->getDefaultStyle()->getFont()->setName('Arial')->setSize(10);
        $sheet = $workbook->getActiveSheet();
        $sheet->setTitle($document['sheet_name'] ?? 'Laporan');
        $columns = $document['columns'];
        $columnCount = max(3, count($columns));
        $lastColumn = Coordinate::stringFromColumnIndex($columnCount);
        $labelEnd = Coordinate::stringFromColumnIndex($columnCount - 1);
        $sheet->setShowGridLines(false);

        $sheet->mergeCells("B1:{$lastColumn}1");
        $sheet->setCellValueExplicit('B1', 'TULOLA · PT. NAPAK TILAS SENI', DataType::TYPE_STRING);
        $sheet->getStyle("A1:{$lastColumn}1")->getFont()->setBold(true)->setSize(14)->getColor()->setARGB('FF4C1D95');
        $sheet->getStyle("A1:{$lastColumn}1")->getAlignment()->setVertical(Alignment::VERTICAL_CENTER);
        $sheet->getRowDimension(1)->setRowHeight(34);
        $logo = public_path('images/logo/nts-logo-light.png');
        if (is_file($logo)) {
            $drawing = new Drawing;
            $drawing->setName('PT. Napak Tilas Seni');
            $drawing->setPath($logo);
            $drawing->setCoordinates('A1');
            $drawing->setHeight(28);
            $drawing->setOffsetX(3);
            $drawing->setOffsetY(7);
            $drawing->setWorksheet($sheet);
        }
        $sheet->mergeCells("A2:{$lastColumn}2");
        $sheet->setCellValueExplicit('A2', $document['title'], DataType::TYPE_STRING);
        $sheet->getStyle("A2:{$lastColumn}2")->getFont()->setBold(true)->setSize(12)->getColor()->setARGB('FFFFFFFF');
        $sheet->getStyle("A2:{$lastColumn}2")->getFill()->setFillType(Fill::FILL_SOLID)->getStartColor()->setARGB('FF4C1D95');
        $sheet->getStyle("A2:{$lastColumn}2")->getAlignment()->setVertical(Alignment::VERTICAL_CENTER)->setWrapText(true);
        $sheet->getRowDimension(2)->setRowHeight(28);

        $context = [
            'Waktu Cetak' => $document['generated_at'],
            'Dicetak Oleh' => $document['generated_by'],
        ];
        if (! empty($document['period'])) {
            $context['Periode'] = $document['period'];
        }
        $context = array_merge($context, $document['context'] ?? []);
        $rowNumber = 3;
        foreach ($context as $label => $value) {
            $sheet->mergeCells("A{$rowNumber}:B{$rowNumber}");
            $sheet->mergeCells("C{$rowNumber}:{$lastColumn}{$rowNumber}");
            $sheet->setCellValueExplicit('A'.$rowNumber, (string) $label, DataType::TYPE_STRING);
            $sheet->setCellValueExplicit('C'.$rowNumber, (string) $value, DataType::TYPE_STRING);
            $sheet->getStyle('A'.$rowNumber)->getFont()->setSize(9)->getColor()->setARGB('FF64748B');
            $sheet->getStyle("A{$rowNumber}:{$lastColumn}{$rowNumber}")->getAlignment()->setVertical(Alignment::VERTICAL_TOP)->setWrapText(true);
            $sheet->getRowDimension($rowNumber)->setRowHeight(max(20, 14 * (int) ceil(mb_strwidth((string) $value) / 85) + 6));
            $rowNumber++;
        }
        $headerRow = ++$rowNumber;
        $firstDataRow = $headerRow + 1;
        $widths = [];
        foreach ($columns as $index => $column) {
            $letter = Coordinate::stringFromColumnIndex($index + 1);
            $width = $column['width'] ?? match ($column['key']) {
                'no' => 6,
                'name', 'item' => 32,
                'description', 'reason', 'remarks' => 36,
                'sku', 'unit' => 14,
                default => in_array($column['format'], ['currency', 'quantity', 'integer'], true) ? 16 : 24,
            };
            $widths[$index] = $width;
            $sheet->getColumnDimension($letter)->setWidth($width);
            $sheet->setCellValueExplicit($letter.$headerRow, $column['label'], DataType::TYPE_STRING);
        }
        $sheet->getStyle("A{$headerRow}:{$lastColumn}{$headerRow}")->getFont()->setBold(true)->getColor()->setARGB('FFFFFFFF');
        $sheet->getStyle("A{$headerRow}:{$lastColumn}{$headerRow}")->getFill()->setFillType(Fill::FILL_SOLID)->getStartColor()->setARGB('FF312E81');
        $sheet->getRowDimension($headerRow)->setRowHeight(32);

        foreach ($document['rows'] as $rowIndex => $row) {
            $rowNumber = $firstDataRow + $rowIndex;
            $lineCount = 1;
            foreach ($columns as $columnIndex => $column) {
                $coordinate = Coordinate::stringFromColumnIndex($columnIndex + 1).$rowNumber;
                $value = $row[$column['key']] ?? '—';
                $numeric = in_array($column['format'], ['currency', 'quantity', 'integer'], true) && is_numeric($value);
                $sheet->setCellValueExplicit($coordinate, $numeric ? (int) $value : (string) $value, $numeric ? DataType::TYPE_NUMERIC : DataType::TYPE_STRING);
                $sheet->getStyle($coordinate)->getNumberFormat()->setFormatCode($this->numberFormat($column['format']));
                $sheet->getStyle($coordinate)->getAlignment()->setHorizontal(match ($column['align'] ?? 'left') {
                    'right' => Alignment::HORIZONTAL_RIGHT,
                    'center' => Alignment::HORIZONTAL_CENTER,
                    default => Alignment::HORIZONTAL_LEFT,
                });
                $lines = 0;
                foreach (explode("\n", (string) $value) as $line) {
                    $lines += max(1, (int) ceil(mb_strwidth($line) / max(1, $widths[$columnIndex] - 3)));
                }
                $lineCount = max($lineCount, $lines);
            }
            $sheet->getRowDimension($rowNumber)->setRowHeight(min(409, max(24, 14 * $lineCount + 8)));
            if ($rowIndex % 2 === 1) {
                $sheet->getStyle("A{$rowNumber}:{$lastColumn}{$rowNumber}")->getFill()->setFillType(Fill::FILL_SOLID)->getStartColor()->setARGB('FFF8FAFC');
            }
        }
        $lastDataRow = $headerRow + count($document['rows']);
        $sheet->setAutoFilter("A{$headerRow}:{$lastColumn}{$lastDataRow}");
        $sheet->freezePane('A'.$firstDataRow);
        if ($document['rows'] === []) {
            $rowNumber = $firstDataRow;
            $sheet->mergeCells("A{$rowNumber}:{$lastColumn}{$rowNumber}");
            $sheet->setCellValueExplicit('A'.$rowNumber, 'Tidak ada data untuk filter ini.', DataType::TYPE_STRING);
            $sheet->getRowDimension($rowNumber)->setRowHeight(30);
        }
        $sheet->getStyle("A{$headerRow}:{$lastColumn}{$rowNumber}")->getAlignment()->setVertical(Alignment::VERTICAL_TOP)->setWrapText(true);
        $sheet->getStyle("A{$headerRow}:{$lastColumn}{$rowNumber}")->getBorders()->getAllBorders()->setBorderStyle(Border::BORDER_THIN)->getColor()->setARGB('FFDCE2EA');
        $rowNumber += 2;
        foreach ($document['summary'] ?? [] as $entry) {
            $sheet->mergeCells("A{$rowNumber}:{$labelEnd}{$rowNumber}");
            $sheet->setCellValueExplicit('A'.$rowNumber, $entry['label'], DataType::TYPE_STRING);
            $value = $entry['value'];
            $numeric = is_numeric($value);
            $sheet->setCellValueExplicit($lastColumn.$rowNumber, $numeric ? (int) $value : (string) $value, $numeric ? DataType::TYPE_NUMERIC : DataType::TYPE_STRING);
            $sheet->getStyle($lastColumn.$rowNumber)->getNumberFormat()->setFormatCode($this->numberFormat($entry['format']));
            $sheet->getStyle("A{$rowNumber}:{$lastColumn}{$rowNumber}")->getFill()->setFillType(Fill::FILL_SOLID)->getStartColor()->setARGB('FFEEF2FF');
            $sheet->getStyle("A{$rowNumber}:{$lastColumn}{$rowNumber}")->getFont()->setBold(true);
            $sheet->getRowDimension($rowNumber)->setRowHeight(24);
            $rowNumber++;
        }
        if (! empty($document['signatures'])) {
            $rowNumber += 2;
            foreach ($document['signatures'] as $role => $name) {
                $sheet->mergeCells("A{$rowNumber}:B{$rowNumber}");
                $sheet->mergeCells("C{$rowNumber}:{$lastColumn}{$rowNumber}");
                $sheet->setCellValueExplicit('A'.$rowNumber, (string) $role, DataType::TYPE_STRING);
                $sheet->setCellValueExplicit('C'.$rowNumber, (string) $name, DataType::TYPE_STRING);
                $sheet->getStyle("A{$rowNumber}:{$lastColumn}{$rowNumber}")->getAlignment()->setVertical(Alignment::VERTICAL_TOP)->setWrapText(true);
                $sheet->getRowDimension($rowNumber)->setRowHeight(max(36, 14 * (int) ceil(mb_strwidth((string) $name) / 85) + 6));
                $rowNumber++;
            }
        }
        $setup = $sheet->getPageSetup();
        $setup->setOrientation(PageSetup::ORIENTATION_LANDSCAPE)->setPaperSize(PageSetup::PAPERSIZE_A4);
        $setup->setFitToWidth(1)->setFitToHeight(0);
        $setup->setRowsToRepeatAtTopByStartAndEnd(1, $headerRow);
        $setup->setPrintArea('A1:'.$lastColumn.($rowNumber - 1));
        $sheet->getPageMargins()->setLeft(0.35)->setRight(0.35)->setTop(0.45)->setBottom(0.45);
        $sheet->getHeaderFooter()->setOddHeader('&LTULOLA · PT. NAPAK TILAS SENI&R'.str_replace('&', '&&', $document['title']));
        $sheet->getHeaderFooter()->setOddFooter('&LPurchasing Tulola&RHalaman &P / &N');
        $sheet->setSelectedCell('A1');

        return $workbook;
    }

    private function numberFormat(string $format): string
    {
        return match ($format) {
            'currency' => '"Rp "#,##0',
            'quantity', 'integer' => '#,##0',
            default => '@',
        };
    }
}
