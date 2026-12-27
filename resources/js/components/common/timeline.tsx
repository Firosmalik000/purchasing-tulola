import type { ReactNode } from 'react';
import { Clock } from 'lucide-react';
import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card';

export type TimelineEvent = {
    id: string | number;
    title: string;
    occurred_at: string;
    actor?: string | null;
    document?: string;
    notes?: string | null;
    content?: ReactNode;
};
export function Timeline({ events, label = 'Riwayat', emptyMessage = 'Belum ada riwayat tercatat.' }: { events: TimelineEvent[]; label?: string; emptyMessage?: string }) {
    if (!events.length) return <p className="text-xs text-muted-foreground">{emptyMessage}</p>;
    return <ol aria-label={label} className="space-y-0">
        {events.map((event) => <li key={event.id} className="group grid grid-cols-1 gap-x-3 sm:grid-cols-[7.5rem_1fr]">
            <time dateTime={event.occurred_at} className="pl-4 pt-0.5 text-[11px] text-muted-foreground tabular-nums sm:pl-0 sm:text-right">{new Date(event.occurred_at).toLocaleString('id-ID', { dateStyle: 'medium', timeStyle: 'short' })}</time>
            <div className="relative min-w-0 space-y-0.5 border-l border-border/80 pb-3 pl-4 group-last:border-transparent group-last:pb-0">
                <span aria-hidden="true" className="absolute -left-[4.5px] top-1.5 size-2 rounded-full bg-primary ring-2 ring-card" />
                <div className="flex min-w-0 flex-wrap items-center gap-1.5">
                    <p className="break-words text-xs font-semibold text-foreground">{event.title}</p>
                    {event.document && <span className="break-all rounded bg-muted px-1.5 py-0.5 font-mono text-[10px] font-medium text-muted-foreground">{event.document}</span>}
                </div>
                {(event.actor || event.notes) && (
                    <div className="space-y-0.5 text-[11px] text-muted-foreground">
                        {event.actor && <p className="break-words">{event.actor}</p>}
                        {event.notes && <p className="whitespace-pre-wrap break-words text-xs text-foreground/85">{event.notes}</p>}
                    </div>
                )}
                {event.content && <div className="pt-1">{event.content}</div>}
            </div>
        </li>)}
    </ol>;
}
export function TimelineCard({ events, title = 'Riwayat Permintaan & Order' }: { events: TimelineEvent[]; title?: string }) {
    return <Card className="border-border/70 shadow-xs"><CardHeader className="border-b border-border/60 px-4 py-2.5"><CardTitle className="flex items-center gap-1.5 text-xs font-semibold"><Clock className="size-3.5 text-muted-foreground" />{title}</CardTitle></CardHeader><CardContent className="p-3.5"><Timeline events={events} label={title} /></CardContent></Card>;
}
