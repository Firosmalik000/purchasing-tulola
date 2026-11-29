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
    if (!events.length) return <p className="text-sm text-muted-foreground">{emptyMessage}</p>;
    return <ol aria-label={label} className="ml-2 border-l border-border">
        {events.map((event) => <li key={event.id} className="relative min-w-0 space-y-1.5 pb-6 pl-6 last:pb-0">
            <span aria-hidden="true" className="absolute -left-1.5 top-1 size-3 rounded-full border-2 border-background bg-primary" />
            <p className="break-words text-sm font-semibold">{event.title}</p>
            {event.document && <p className="break-all font-mono text-xs text-muted-foreground">{event.document}</p>}
            {event.actor && <p className="break-words text-xs text-muted-foreground">{event.actor}</p>}
            <time dateTime={event.occurred_at} className="block text-xs text-muted-foreground">{new Date(event.occurred_at).toLocaleString('id-ID', { dateStyle: 'medium', timeStyle: 'short' })}</time>
            {event.notes && <p className="whitespace-pre-wrap break-words text-sm">{event.notes}</p>}
            {event.content}
        </li>)}
    </ol>;
}
export function TimelineCard({ events, title = 'Riwayat Permintaan & Order' }: { events: TimelineEvent[]; title?: string }) {
    return <Card className="border-border/70 shadow-xs"><CardHeader className="border-b border-border/60"><CardTitle className="flex items-center gap-2 text-base"><Clock className="size-4" />{title}</CardTitle></CardHeader><CardContent className="pt-5"><Timeline events={events} label={title} /></CardContent></Card>;
}
