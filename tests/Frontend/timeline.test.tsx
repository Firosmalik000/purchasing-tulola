import { expect, test } from 'bun:test';
import { renderToStaticMarkup } from 'react-dom/server';
import { Timeline } from '../../resources/js/components/common/timeline';

test('timeline renders semantic events with actor, document, notes and dates without interpreting user content', () => {
    const html = renderToStaticMarkup(<Timeline label="Perjalanan Order" events={[
        { id: 'pr', title: 'Diajukan', occurred_at: '2026-11-01T08:00:00Z', document: 'REQ/1', actor: 'PIC', notes: '<script>unsafe</script>' },
        { id: 'po', title: 'Selesai', occurred_at: '2026-11-02T08:00:00Z', content: <a href="/central/orders/1">Detail</a> },
    ]} />);
    expect(html).toContain('<ol aria-label="Perjalanan Order"');
    expect((html.match(/<li /g) ?? []).length).toBe(2);
    expect(html).toContain('dateTime="2026-11-01T08:00:00Z"');
    expect(html).toContain('REQ/1');
    expect(html).toContain('PIC');
    expect(html).toContain('&lt;script&gt;unsafe&lt;/script&gt;');
    expect(html.indexOf('Diajukan')).toBeLessThan(html.indexOf('Selesai'));
    expect(html).toContain('href="/central/orders/1"');
});

test('empty timeline has a clear empty state and no invented event', () => {
    const html = renderToStaticMarkup(<Timeline events={[]} />);
    expect(html).toContain('Belum ada riwayat tercatat.');
    expect(html).not.toContain('<li');
});
