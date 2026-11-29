import { TableCell, TableRow } from '@/components/ui/table';
import { Skeleton } from '@/components/ui/skeleton';

type Props = { loading?: boolean; error?: string | null; empty: boolean; colSpan: number; emptyMessage?: string };
export function TableState({ loading = false, error, empty, colSpan, emptyMessage = 'Tidak ada data untuk filter ini' }: Props) {
    if (!loading && !error && !empty) return null;
    return <TableRow><TableCell colSpan={Math.max(1, colSpan)} className="px-4 py-8 text-center">
        {loading ? <div role="status" aria-label="Memuat data"><Skeleton className="h-16 w-full" /></div>
            : error ? <p role="alert" className="text-sm text-destructive">{error}</p>
                : <p className="text-sm text-muted-foreground">{emptyMessage}</p>}
    </TableCell></TableRow>;
}
