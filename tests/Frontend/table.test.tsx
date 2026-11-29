import { expect, test } from 'bun:test';
import React from 'react';
import { renderToStaticMarkup } from 'react-dom/server';
import { Table, TableHeader, TableBody, TableRow, TableHead, TableCell } from '../../resources/js/components/ui/table';
import { TableState } from '../../resources/js/components/common/table-state';

test('primitive tabel mempertahankan semantik, props dan konten aman', () => {
    const html = renderToStaticMarkup(<Table className="text-xs" aria-label="Daftar"><TableHeader><TableRow><TableHead>Nama</TableHead></TableRow></TableHeader><TableBody><TableRow><TableCell colSpan={2}>{'<script>unsafe</script>'}</TableCell></TableRow></TableBody></Table>);
    expect(html).toContain('<table');
    expect(html).toContain('aria-label="Daftar"');
    expect(html).toContain('scope="col"');
    expect(html).toContain('colSpan="2"');
    expect(html).toContain('&lt;script&gt;unsafe&lt;/script&gt;');
    expect(html).not.toContain('<script>');
});

test('table state prioritas loading, error, kosong dan tanpa state', () => {
    const render = (props: React.ComponentProps<typeof TableState>) => renderToStaticMarkup(<Table><TableBody><TableState {...props} /></TableBody></Table>);
    const loading = render({ loading: true, error: 'Gagal', empty: true, colSpan: 4 });
    expect(loading).toContain('role="status"');
    expect(loading).not.toContain('Gagal');
    const error = render({ error: 'Gagal', empty: true, colSpan: 4 });
    expect(error).toContain('role="alert"');
    expect(error).toContain('Gagal');
    expect(render({ empty: true, colSpan: 0 })).toContain('colSpan="1"');
    expect(render({ empty: false, colSpan: 3 })).not.toContain('<tr');
});
