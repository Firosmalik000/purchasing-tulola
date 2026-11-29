import { expect, test } from 'bun:test';
import React from 'react';
import { renderToStaticMarkup } from 'react-dom/server';
import { CatalogItemSelect, groupCatalogItems } from '../../resources/js/components/store/catalog-item-select';

const items = [{ id: 1, sku: 'A1', name: 'Barang Satu', category: { id: 1, name: 'A' } }];
test('reset katalog terpisah dari trigger dan disabled tidak mengirim payload', () => {
    const html = renderToStaticMarkup(<CatalogItemSelect name="item_id" value="1" items={items} onChange={() => {}} />);
    const trigger = html.match(/<button\b[\s\S]*?<\/button>/)?.[0] ?? '';
    expect(trigger).not.toContain('role="button"');
    expect(trigger).not.toContain('title="Reset"');
    expect(html).toContain('aria-label="Reset pilihan barang"');
    const disabled = renderToStaticMarkup(<CatalogItemSelect name="item_id" value="1" items={items} onChange={() => {}} disabled />);
    expect(disabled.match(/<input[^>]*type="hidden"[^>]*>/)?.[0]).toContain('disabled=""');
});

test('urutan opsi keyboard mengikuti kelompok yang terlihat untuk kategori berselang', () => {
    const mixed = [items[0], { id: 2, sku: 'B1', name: 'Barang Dua', category: { id: 2, name: 'B' } }, { id: 3, sku: 'A2', name: 'Barang Tiga', category: { id: 1, name: 'A' } }];
    const groups = groupCatalogItems(mixed);
    expect(groups.map((group) => group.categoryName)).toEqual(['A', 'B']);
    expect(groups.flatMap((group) => group.items).map((item) => item.id)).toEqual([1, 3, 2]);
    expect(mixed.map((item) => item.id)).toEqual([1, 2, 3]);
    expect(groupCatalogItems([])).toEqual([]);
});
