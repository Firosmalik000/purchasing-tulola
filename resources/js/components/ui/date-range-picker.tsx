import { useEffect, useRef, useState } from 'react';
import { Calendar, ChevronLeft, ChevronRight } from 'lucide-react';
import { Button } from '@/components/ui/button';
import { Popover, PopoverContent, PopoverTrigger } from '@/components/ui/popover';
import { cn } from '@/lib/utils';
import { calendarDate, calendarIso, displayRangeDate, normalizeRangeDate, selectRangeDay, type DateRangeValue } from '@/lib/date-range';

type Props = {
    value?: DateRangeValue;
    defaultValue?: DateRangeValue;
    onChange?: (range: DateRangeValue) => void;
    fromName?: string;
    toName?: string;
    disabled?: boolean;
    className?: string;
    id?: string;
    'aria-label'?: string;
};
const empty = { from: '', to: '' };
export function DateRangePicker({ value, defaultValue = empty, onChange, fromName = 'date_from', toName = 'date_to', disabled = false, className, id, 'aria-label': label = 'Rentang tanggal' }: Props) {
    const normalize = (range: DateRangeValue) => ({ from: normalizeRangeDate(range.from), to: normalizeRangeDate(range.to) });
    const [internal, setInternal] = useState(() => normalize(defaultValue));
    const range = value ? normalize(value) : internal;
    const [draft, setDraft] = useState(range);
    const [open, setOpen] = useState(false);
    const [month, setMonth] = useState(() => calendarDate(range.from) || new Date());
    const [focusDay, setFocusDay] = useState<string | null>(null);
    const dayButtons = useRef(new Map<string, HTMLButtonElement>());
    useEffect(() => { if (!value) setInternal(normalize(defaultValue)); }, [defaultValue.from, defaultValue.to, value]);
    useEffect(() => { if (focusDay) dayButtons.current.get(focusDay)?.focus(); }, [focusDay, month]);
    const year = month.getFullYear();
    const monthIndex = month.getMonth();
    const monthLabel = month.toLocaleDateString('id-ID', { month: 'long', year: 'numeric' });
    const days = new Date(year, monthIndex + 1, 0).getDate();
    function commit(next: DateRangeValue) { setInternal(next); onChange?.(next); setOpen(false); }
    function changeOpen(next: boolean) {
        if (next) { setDraft(range); setMonth(calendarDate(range.from) || new Date()); }
        setOpen(next);
    }
    const summary = range.from && range.to ? `${displayRangeDate(range.from)} – ${displayRangeDate(range.to)}` : range.from ? `${displayRangeDate(range.from)} – …` : range.to ? `… – ${displayRangeDate(range.to)}` : 'Pilih rentang tanggal';
    return <div className="min-w-0 w-full">
        <input type="hidden" name={fromName} value={range.from} disabled={disabled} />
        <input type="hidden" name={toName} value={range.to} disabled={disabled} />
        <Popover open={open} onOpenChange={changeOpen}>
            <PopoverTrigger asChild><Button id={id} type="button" variant="outline" disabled={disabled} aria-label={`${label}: ${summary}`} className={cn('h-8.5 w-full min-w-0 justify-start gap-2 px-2.5 text-xs font-normal', className)}><Calendar className="size-3.5 shrink-0 text-muted-foreground" /><span className="truncate">{summary}</span></Button></PopoverTrigger>
            <PopoverContent align="start" collisionPadding={12} className="z-[70] max-h-[var(--radix-popover-content-available-height)] w-80 max-w-[calc(100vw-1.5rem)] overflow-y-auto p-3" aria-label="Pilih rentang tanggal">
                <div className="mb-3 flex items-center justify-between gap-2">
                    <Button type="button" size="icon" variant="ghost" className="size-8" aria-label="Bulan sebelumnya" onClick={() => setMonth(new Date(year, monthIndex - 1, 1))}><ChevronLeft className="size-4" /></Button>
                    <span aria-live="polite" className="text-sm font-semibold capitalize">{monthLabel}</span>
                    <Button type="button" size="icon" variant="ghost" className="size-8" aria-label="Bulan berikutnya" onClick={() => setMonth(new Date(year, monthIndex + 1, 1))}><ChevronRight className="size-4" /></Button>
                </div>
                <p aria-live="polite" className="mb-2 text-xs text-muted-foreground">{!draft.from || draft.to ? 'Pilih tanggal awal' : 'Pilih tanggal akhir'}</p>
                <div className="grid grid-cols-7 text-center">
                    {['Min', 'Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab'].map((day) => <span key={day} className="py-1 text-[10px] text-muted-foreground">{day}</span>)}
                    {Array.from({ length: new Date(year, monthIndex, 1).getDay() }, (_, index) => <span key={`blank-${index}`} />)}
                    {Array.from({ length: days }, (_, index) => {
                        const date = new Date(year, monthIndex, index + 1);
                        const iso = calendarIso(date);
                        const endpoint = iso === draft.from || iso === draft.to;
                        const selected = !!draft.from && !!draft.to && iso >= draft.from && iso <= draft.to;
                        return <button key={iso} ref={(element) => { if (element) dayButtons.current.set(iso, element); else dayButtons.current.delete(iso); }} type="button" aria-label={date.toLocaleDateString('id-ID', { day: 'numeric', month: 'long', year: 'numeric' })} aria-pressed={endpoint || selected}
                            className={cn('my-0.5 flex min-h-9 min-w-0 items-center justify-center rounded text-xs focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring', endpoint ? 'bg-primary font-semibold text-primary-foreground' : selected ? 'bg-primary/15 text-foreground' : 'hover:bg-muted')}
                            onClick={() => setDraft((current) => selectRangeDay(current, iso))}
                            onKeyDown={(event) => {
                                const delta = { ArrowLeft: -1, ArrowRight: 1, ArrowUp: -7, ArrowDown: 7 }[event.key];
                                if (delta !== undefined) { event.preventDefault(); const next = new Date(year, monthIndex, index + 1 + delta); setMonth(next); setFocusDay(calendarIso(next)); }
                            }}>{index + 1}</button>;
                    })}
                </div>
                <p className="mt-3 break-words text-xs" aria-live="polite">{draft.from ? displayRangeDate(draft.from) : '—'} – {draft.to ? displayRangeDate(draft.to) : '—'}</p>
                <div className="mt-3 flex flex-wrap justify-between gap-2 border-t pt-3">
                    <Button type="button" variant="ghost" size="sm" onClick={() => commit(empty)}>Hapus</Button>
                    <Button type="button" size="sm" disabled={!draft.from || !draft.to} onClick={() => commit(draft)}>Pilih Rentang</Button>
                </div>
            </PopoverContent>
        </Popover>
    </div>;
}
