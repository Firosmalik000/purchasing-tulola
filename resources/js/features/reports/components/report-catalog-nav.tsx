import { Boxes, CheckCircle2, Clock, FileText, History, Package, Scale, Sparkles, Store, type LucideIcon } from 'lucide-react';
import { cn } from '@/lib/utils';
import type { ReportTypeOption } from '@/types/report';

const icons: Record<string, LucideIcon> = {
    'purchasing-request': FileText, 'request-by-store': Store, 'special-request': Sparkles,
    order: Package, 'outstanding-order': Clock, 'received-order': CheckCircle2,
    'stock-by-store': Boxes, 'stock-vs-standard': Scale, 'stock-update-history': History,
};

type Props = { reportTypes: ReportTypeOption[]; onSelect: (type: string) => void };

export function ReportCatalogNav({ reportTypes, onSelect }: Props) {
    return (
        <nav aria-label="Jenis laporan" className="grid gap-4 sm:grid-cols-2 xl:grid-cols-3">
            {reportTypes.map((type) => {
                const Icon = icons[type.value] ?? FileText;
                return <button type="button" key={type.value} onClick={() => onSelect(type.value)}
                    className={cn('group flex min-h-28 min-w-0 items-center gap-4 rounded-xl border border-border bg-card p-5 text-left text-sm font-semibold shadow-xs transition-colors hover:border-primary/50 hover:bg-muted/30 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring',
                        'text-foreground')}>
                    <Icon aria-hidden="true" className="size-6 shrink-0 text-primary" />
                    <span>{type.label}</span>
                </button>;
            })}
        </nav>
    );
}
