import { expect, test } from 'bun:test';
import React from 'react';
import { renderToStaticMarkup } from 'react-dom/server';
import { paginateRows } from '../../resources/js/lib/pagination';
import { DataTable } from '../../resources/js/components/common/data-table';
import { PaginationLinks, paginationSizeUrl } from '../../resources/js/components/common/pagination-links';
import { reportFilterQuery } from '../../resources/js/features/reports/report-query';

test('pagination mencakup semua baris tepat sekali tanpa mengubah sumber rekap', () => {
    const rows = Object.freeze(Array.from({ length: 47 }, (_, id) => ({ id, quantity: id + 1 })));
    const pages = [1, 2, 3, 4].map((page) => paginateRows(rows, page, 15));
    expect(pages.flatMap((page) => page.rows)).toEqual([...rows]);
    expect(pages.map(({ from, to, total }) => [from, to, total])).toEqual([[1, 15, 47], [16, 30, 47], [31, 45, 47], [46, 47, 47]]);
    expect(rows.reduce((sum, row) => sum + row.quantity, 0)).toBe(1128);
    expect(pages[0].links[0].url).toBeNull();
    expect(pages[3].links.at(-1)?.url).toBeNull();
});

test('halaman dikoreksi ketika hasil menyusut, kosong, atau parameter tidak valid', () => {
    expect(paginateRows([1, 2], 9, 15).page).toBe(1);
    expect(paginateRows([], 8, 15)).toMatchObject({ rows: [], page: 1, lastPage: 1, from: 0, to: 0, total: 0 });
    expect(paginateRows([1, 2], -5, 0)).toMatchObject({ rows: [1], page: 1, limit: 1 });
    expect(paginateRows([1, 2], NaN, Infinity)).toMatchObject({ rows: [1, 2], page: 1, limit: 15 });
    const result = paginateRows(Array.from({ length: 1000 }, (_, i) => i), 30, 15);
    expect(result.links.length).toBeLessThanOrEqual(11);
    expect(result.links.filter((link) => link.active).map((link) => link.page)).toEqual([30]);
});

test('tabel global merender 15 baris, total penuh dan state kosong', () => {
    const props = { columns: [{ key: 'name', label: 'Nama', render: (row: { name: string }) => row.name }], getRowKey: (row: { name: string }) => row.name };
    const html = renderToStaticMarkup(<DataTable {...props} rows={Array.from({ length: 20 }, (_, i) => ({ name: `Barang-${i + 1}` }))} />);
    expect(html).toContain('Barang-15');
    expect(html).not.toContain('Barang-16');
    expect(html).toContain('>20</strong>');
    expect(html).toContain('aria-current="page"');
    expect(renderToStaticMarkup(<DataTable {...props} rows={[]} />)).toContain('Tidak ada data');
});

test('kontrol pagination lokal memanggil callback halaman dan ukuran', () => {
    let page = 1;
    let limit = 15;
    const result = paginateRows(Array.from({ length: 40 }, (_, i) => i), 1, 15);
    const tree = PaginationLinks({ links: result.links, total: 40, perPage: limit, onPageChange: (value) => { page = value; }, onPerPageChange: (value) => { limit = value; } });
    const elements: React.ReactElement<Record<string, unknown>>[] = [];
    function visit(node: React.ReactNode) {
        React.Children.forEach(node, (child) => { if (React.isValidElement<Record<string, unknown>>(child)) { elements.push(child); visit(child.props.children as React.ReactNode); } });
    }
    visit(tree);
    const select = elements.find((element) => element.type === 'select')!;
    (select.props.onChange as (event: { target: { value: string } }) => void)({ target: { value: '25' } });
    expect(limit).toBe(25);
    const next = elements.filter((element) => typeof element.props.onClick === 'function').at(-1)!;
    (next.props.onClick as () => void)();
    expect(page).toBe(2);
});

test('export mempertahankan filter dan mengabaikan pagination serta state drawer', () => {
    const filters = { report: 'purchasing-request', date_from: '2026-11-01', date_to: '2026-11-30', store_id: 3, category_id: null, order_id: null, page: 4, per_page: 15, view: 'report' };
    const query = new URLSearchParams(reportFilterQuery(filters));
    expect(Object.fromEntries(query)).toEqual({ report: 'purchasing-request', date_from: '2026-11-01', date_to: '2026-11-30', store_id: '3' });
    expect(new URLSearchParams(reportFilterQuery({ ...filters, store_id: null, category_id: 5 })).get('store_id')).toBeNull();
    expect(new URLSearchParams(reportFilterQuery({ ...filters, category_id: 5 })).get('category_id')).toBe('5');
});

test('ukuran halaman server mempertahankan filter dan mereset dua paginator inventory', () => {
    const url = paginationSizeUrl('/central/inventory?tab=movements&store_id=2&page=4&movement_page=8', 25, 'movement_page');
    const query = new URL('https://test.local' + url).searchParams;
    expect(Object.fromEntries(query)).toEqual({ tab: 'movements', store_id: '2', page: '1', movement_page: '1', per_page: '25' });
    const html = renderToStaticMarkup(<PaginationLinks pagination={{ total: 45, per_page: 20, from: 21, to: 40 }} />);
    expect(html).toContain('<option value="20" selected="">20</option>');
    expect(html).toContain('>45</strong>');
});
