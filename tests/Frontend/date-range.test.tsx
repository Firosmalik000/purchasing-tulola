import { expect, test } from 'bun:test';
import { renderToStaticMarkup } from 'react-dom/server';
import { DateRangePicker } from '../../resources/js/components/ui/date-range-picker';
import { calendarDate, calendarIso, normalizeRangeDate, selectRangeDay } from '../../resources/js/lib/date-range';

test('range selection supports reverse selection, same day and starting a fresh range', () => {
    expect(selectRangeDay({from: '', to: ''}, '2026-11-20')).toEqual({from:'2026-11-20',to:''});
    expect(selectRangeDay({from:'2026-11-20',to:''}, '2026-11-01')).toEqual({from:'2026-11-01',to:'2026-11-20'});
    expect(selectRangeDay({from:'2026-11-20',to:''}, '2026-11-20')).toEqual({from:'2026-11-20',to:'2026-11-20'});
    expect(selectRangeDay({from:'2026-11-01',to:'2026-11-20'}, '2026-12-02')).toEqual({from:'2026-12-02',to:''});
});
test('dates normalize without timezone shifts and reject impossible dates', () => {
    expect(normalizeRangeDate('30/11/2026')).toBe('2026-11-30');
    expect(normalizeRangeDate('29/02/2028')).toBe('2028-02-29');
    expect(normalizeRangeDate('29/02/2026')).toBe('');
    expect(calendarDate('2026-11-31')).toBeNull();
    expect(calendarIso(new Date(2026, 10, 1))).toBe('2026-11-01');
});
test('one trigger renders a range but preserves two ISO filter fields', () => {
    const html = renderToStaticMarkup(<DateRangePicker defaultValue={{from:'01/11/2026',to:'2026-11-30'}} />);
    expect((html.match(/<button /g) ?? []).length).toBe(1);
    expect(html).toContain('01/11/2026 – 30/11/2026');
    expect(html).toContain('name="date_from" value="2026-11-01"');
    expect(html).toContain('name="date_to" value="2026-11-30"');
    expect(html).toContain('type="button"');
});
test('disabled ranges omit form payload and empty values remain clearable', () => {
    const html = renderToStaticMarkup(<DateRangePicker disabled value={{from:'',to:''}} />);
    expect((html.match(/disabled=""/g) ?? []).length).toBe(3);
    expect(html).toContain('Pilih rentang tanggal');
});
