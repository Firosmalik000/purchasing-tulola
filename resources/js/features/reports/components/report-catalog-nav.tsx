import { Boxes, CheckCircle2, Clock, FileText, History, Package, Scale, Sparkles, Store, type LucideIcon } from 'lucide-react';
import { cn } from '@/lib/utils';
import type { ReportTypeOption } from '@/types/report';

const icons: Record<string, LucideIcon> = {
    'purchasing-request': FileText, 'request-by-store': Store, 'special-request': Sparkles,
    order: Package, 'outstanding-order': Clock, 'received-order': CheckCircle2,
    'stock-by-store': Boxes, 'stock-vs-standard': Scale, 'stock-update-history': History,
};

type Props = { reportTypes: ReportTypeOption[]; onSelect: (type: string) => void };

const groups = [
    {
        title: 'Purchasing',
        description: 'Permintaan, order, dan penerimaan barang',
        types: ['purchasing-request', 'request-by-store', 'order', 'outstanding-order', 'received-order'],
    },
    {
        title: 'Inventory',
        description: 'Posisi stok, standar, dan riwayat perubahan',
        types: ['stock-by-store', 'stock-vs-standard', 'stock-update-history'],
    },
    {
        title: 'Permintaan Khusus',
        description: 'Item di luar katalog barang reguler',
        types: ['special-request'],
    },
] as const;

export function ReportCatalogNav({ reportTypes, onSelect }: Props) {
    return (
        <nav aria-label="Jenis laporan" className="space-y-7">
            {groups.map((group) => {
                const types = group.types.map((value) => reportTypes.find((type) => type.value === value)).filter((type): type is ReportTypeOption => Boolean(type));
                if (types.length === 0) return null;
                return <section key={group.title} aria-labelledby={`report-group-${group.title}`} className="space-y-3">
                    <div>
                        <h2 id={`report-group-${group.title}`} className="text-sm font-semibold tracking-wide text-foreground uppercase">{group.title}</h2>
                        <p className="mt-1 text-xs text-muted-foreground">{group.description}</p>
                    </div>
                    <div className="grid gap-4 sm:grid-cols-2 xl:grid-cols-3">
                        {types.map((type) => {
                            const Icon = icons[type.value] ?? FileText;
                            return <button type="button" key={type.value} onClick={() => onSelect(type.value)}
                                className={cn('group flex min-h-24 min-w-0 items-center gap-3.5 rounded-xl border border-border bg-card p-4 text-left text-sm font-semibold shadow-xs transition-colors hover:border-primary/50 hover:bg-muted/30 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring',
                                    'text-foreground')}>
                                <Icon aria-hidden="true" className="size-6 shrink-0 text-primary" />
                                <span>{type.label}</span>
                            </button>;
                        })}
                    </div>
                </section>;
            })}
        </nav>
    );
}
