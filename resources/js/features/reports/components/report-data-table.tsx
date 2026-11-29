import { DataTable } from '@/components/common/data-table';
import { Card, CardContent } from '@/components/ui/card';
import type { ReportColumn } from '@/types/report';
import { formatReportCell, getColumnAlignmentClass } from '../report-utils';

type Props = { columns: ReportColumn[]; rows: Record<string, string | number | null>[] };

export function ReportDataTable({ columns, rows }: Props) {
    return <Card className="gap-0 overflow-hidden border-border/70 py-0 shadow-2xs"><CardContent className="p-0">
        <DataTable<Record<string, string | number | null>> rows={rows} getRowKey={(_, index) => index} detailTitle="Detail Baris Laporan" emptyMessage="Tidak ada data untuk filter ini"
            columns={columns.map((column) => ({ key: column.key, label: column.label, render: (row) => formatReportCell(row[column.key], column.format), className: `${getColumnAlignmentClass(column.align)} ${column.align === 'right' ? 'font-mono tabular-nums' : ''}` }))}
            getDetailFields={(row) => columns.map((column) => ({ label: column.label, value: String(formatReportCell(row[column.key], column.format)) }))} />
    </CardContent></Card>;
}
