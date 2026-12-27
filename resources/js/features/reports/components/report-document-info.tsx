import { Badge } from '@/components/ui/badge';
import { Card, CardContent, CardHeader } from '@/components/ui/card';

type Props = {
    context: Record<string, string>;
};

export function ReportDocumentInfo({ context }: Props) {
    if (Object.keys(context).length === 0) return null;

    const isRecap = 'Cakupan Toko' in context;
    const entries = Object.entries(context);

    return (
        <Card className="gap-0 border-border/70 py-0 shadow-2xs">
            <CardHeader className="border-b border-border/60 bg-muted/20 px-3 py-2">
                <div className="flex items-center justify-between">
                    <span className="text-xs font-semibold tracking-wider text-muted-foreground uppercase">
                        {isRecap
                            ? 'Ringkasan Rekap Purchasing'
                            : 'Informasi Dokumen Purchasing'}
                    </span>
                    {(context['Cakupan Toko'] || context['Order No']) && (
                        <Badge variant="outline">{context['Cakupan Toko'] || context['Order No']}</Badge>
                    )}
                </div>
            </CardHeader>
            <CardContent className="p-0">
                <dl
                    className="grid grid-cols-1 divide-x-0 divide-y divide-border/60 sm:grid-cols-2 lg:grid-cols-3 lg:divide-x"
                >
                    {entries.map(([label, value]) => (
                        <div key={label} className="min-w-0 p-3">
                            <dt className="text-[9px] font-semibold tracking-wider text-muted-foreground uppercase">
                                {label}
                            </dt>
                            <dd className="mt-1 whitespace-normal break-words text-xs font-semibold leading-4.5 text-foreground">
                                {value || '—'}
                            </dd>
                        </div>
                    ))}
                </dl>
            </CardContent>
        </Card>
    );
}
