export type DateRangeValue = { from: string; to: string };

export function calendarDate(value: string): Date | null {
    const iso = value.match(/^(\d{4})-(\d{2})-(\d{2})$/);
    const dmy = value.match(/^(\d{2})\/(\d{2})\/(\d{4})$/);
    if (!iso && !dmy) return null;
    const [year, month, day] = iso ? [+iso[1], +iso[2], +iso[3]] : [+dmy![3], +dmy![2], +dmy![1]];
    const date = new Date(year, month - 1, day);
    return date.getFullYear() === year && date.getMonth() === month - 1 && date.getDate() === day ? date : null;
}
export function calendarIso(date: Date): string {
    return `${date.getFullYear()}-${String(date.getMonth() + 1).padStart(2, '0')}-${String(date.getDate()).padStart(2, '0')}`;
}
export function normalizeRangeDate(value: string): string {
    const date = calendarDate(value);
    return date ? calendarIso(date) : '';
}
export function displayRangeDate(value: string): string {
    const date = calendarDate(value);
    return date ? `${String(date.getDate()).padStart(2, '0')}/${String(date.getMonth() + 1).padStart(2, '0')}/${date.getFullYear()}` : '';
}
export function selectRangeDay(range: DateRangeValue, day: string): DateRangeValue {
    if (!range.from || range.to) return { from: day, to: '' };
    return day < range.from ? { from: day, to: range.from } : { from: range.from, to: day };
}
