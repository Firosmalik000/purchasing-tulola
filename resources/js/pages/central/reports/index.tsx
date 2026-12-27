import { useState } from 'react';
import { Head, router, usePage } from '@inertiajs/react';
import { DocumentActions } from '@/components/common/document-actions';
import { Drawer, DrawerBody, DrawerClose, DrawerContent, DrawerFooter, DrawerHeader, DrawerTitle } from '@/components/common/drawer';
import { PageHeader } from '@/components/common/page-header';
import { ReportCatalogNav } from '@/features/reports/components/report-catalog-nav';
import { ReportDataTable } from '@/features/reports/components/report-data-table';
import { ReportDocumentInfo } from '@/features/reports/components/report-document-info';
import { ReportFilterPanel } from '@/features/reports/components/report-filter-panel';
import { ReportSummarySignatures } from '@/features/reports/components/report-summary-signatures';
import { Badge } from '@/components/ui/badge';
import { Button } from '@/components/ui/button';
import type { ReportPageProps } from '@/types/report';
import { reportFilterQuery } from '@/features/reports/report-query';

export default function ReportIndex({ report, reportTypes, stores, categories, filters }: ReportPageProps) {
    const page = usePage();
    const [reportOpen, setReportOpen] = useState(() => new URLSearchParams(page.url.split('?')[1] ?? '').get('view') === 'report');
    function openReport(type: string) {
        if (type === report.type) { setReportOpen(true); return; }
        const { order_id: _orderId, ...sharedFilters } = filters;
        router.get('/central/reports', { ...sharedFilters, report: type, view: 'report' }, { only: ['report', 'filters'], preserveState: true, preserveScroll: true, onSuccess: () => setReportOpen(true) });
    }
    const exportQuery = reportFilterQuery(filters);
    const store = stores.find((entry) => entry.id === filters.store_id);
    const category = categories.find((entry) => entry.id === filters.category_id);
    const storeLabel = store ? `${store.code} — ${store.name}` : 'Semua Toko';
    return <>
        <Head title={`Laporan: ${report.title}`} />
        <main className="flex min-w-0 flex-1 flex-col gap-5 p-4 md:p-6">
            <PageHeader title="Laporan" />
            <ReportCatalogNav reportTypes={reportTypes} onSelect={openReport} />
            <Drawer open={reportOpen} onOpenChange={setReportOpen}>
            <DrawerContent className="w-full sm:w-[80vw] sm:max-w-4xl">
            <DrawerHeader className="py-4"><DrawerTitle>{report.title}</DrawerTitle></DrawerHeader>
            <DrawerBody className="space-y-3 p-4">
            <section className="min-w-0 space-y-3">
                <div className="flex flex-col gap-4 sm:flex-row sm:items-center sm:justify-between">
                    <div className="min-w-0 space-y-2">

                        <div className="flex flex-wrap items-center gap-2 text-xs text-muted-foreground">
                            <span>{report.period_label}: {report.period}</span><span aria-hidden="true">·</span><span>{storeLabel}</span>
                            {category && <><span aria-hidden="true">·</span><span>{category.name}</span></>}
                            {report.is_snapshot && <Badge variant="secondary">Stok Saat Ini</Badge>}
                            <Badge variant="outline">{report.rows.length} baris</Badge>
                        </div>
                    </div>
                    <div className="flex shrink-0 justify-end">
                        <DocumentActions printUrl={`/central/reports/print?${exportQuery}`} pdfUrl={`/central/reports/pdf?${exportQuery}`} excelUrl={`/central/reports/excel?${exportQuery}`} />
                    </div>
                </div>
                <ReportFilterPanel key={`${report.type}:${filters.date_from}:${filters.date_to}:${filters.store_id}:${filters.category_id}`} report={report} filters={filters} stores={stores} categories={categories} />
                <ReportDocumentInfo context={report.context} />
                <ReportDataTable key={`${exportQuery}:${report.generated_at}`} columns={report.columns} rows={report.rows} />
                <ReportSummarySignatures summary={report.summary} signatures={report.signatures} />
            </section>
            </DrawerBody>
            <DrawerFooter className="py-3"><DrawerClose asChild><Button type="button" variant="outline">Tutup</Button></DrawerClose></DrawerFooter>
            </DrawerContent>
            </Drawer>
        </main>
    </>;
}

ReportIndex.layout = { breadcrumbs: [{ title: 'Portal Pusat', href: '/central/dashboard' }, { title: 'Laporan', href: '/central/reports' }] };
