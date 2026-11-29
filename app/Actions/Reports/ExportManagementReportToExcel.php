<?php

namespace App\Actions\Reports;

use App\Services\ExcelDocument;
use Symfony\Component\HttpFoundation\StreamedResponse;

class ExportManagementReportToExcel
{
    /** @param array<string, mixed> $report */
    public function handle(array $report): StreamedResponse
    {
        return app(ExcelDocument::class)->download($report, $report['type'].'-'.now()->format('Ymd-His').'.xlsx');
    }
}
