import { useState, type ReactNode } from 'react';
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from '@/components/ui/table';
import { paginateRows } from '@/lib/pagination';
import { DataTableRow } from './data-table-row';
import { PaginationLinks } from './pagination-links';
import { TableState } from './table-state';

export type DataTableColumn<T> = { key: string; label: string; render: (row: T) => ReactNode; className?: string };
type Props<T> = {
    columns: readonly DataTableColumn<T>[];
    rows: readonly T[];
    getRowKey: (row: T, index: number) => string | number;
    getDetailFields?: (row: T) => { label: string; value: string }[];
    detailTitle?: string;
    emptyMessage?: string;
};

/** Pagination affects presentation only. Callers retain the full rows for totals and export. */
export function DataTable<T>({ columns, rows, getRowKey, getDetailFields, detailTitle, emptyMessage }: Props<T>) {
    const [page, setPage] = useState(1);
    const [limit, setLimit] = useState(15);
    const result = paginateRows(rows, page, limit);
    return <div>
        <div className="overflow-x-auto">
            <Table className="min-w-max text-left">
                <TableHeader className="border-b border-border/60 bg-muted/50 text-[11px] font-bold tracking-wider text-muted-foreground uppercase">
                    <TableRow>{columns.map((column) => <TableHead key={column.key} className={`px-4 py-3 ${column.className ?? ''}`}>{column.label}</TableHead>)}</TableRow>
                </TableHeader>
                <TableBody className="divide-y divide-border/50">
                    <TableState empty={result.total === 0} colSpan={columns.length} emptyMessage={emptyMessage} />
                    {result.rows.map((row, index) => {
                        const cells = columns.map((column) => <TableCell key={column.key} className={`max-w-72 px-4 py-3 align-middle text-xs ${column.className ?? ''}`}>{column.render(row)}</TableCell>);
                        const key = getRowKey(row, result.offset + index);
                        return getDetailFields ? <DataTableRow key={key} detailTitle={detailTitle} detailFields={getDetailFields(row)}>{cells}</DataTableRow> : <TableRow key={key}>{cells}</TableRow>;
                    })}
                </TableBody>
            </Table>
        </div>
        <PaginationLinks className="border-t border-border/60 p-3" links={result.links} total={result.total} from={result.from} to={result.to} perPage={result.limit} onPageChange={setPage} onPerPageChange={(value) => { setLimit(value); setPage(1); }} />
    </div>;
}
