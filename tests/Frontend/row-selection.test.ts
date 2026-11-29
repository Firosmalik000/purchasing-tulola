import { expect, test } from 'bun:test';
import { toggleSelectedRows } from '../../resources/js/lib/row-selection';

test('pilihan lintas halaman menjaga baris lengkap untuk preview dan payload yang sama', () => {
    const first = Object.freeze([{ id: 1, store: 'PP' }, { id: 2, store: 'PIM' }]);
    const second = [{ id: 3, store: 'HO' }];
    const selected = toggleSelectedRows(toggleSelectedRows([], first), second);
    expect(selected.map((row) => row.id)).toEqual([1, 2, 3]);
    expect(selected.map((row) => row.store)).toEqual(['PP', 'PIM', 'HO']);
    expect(toggleSelectedRows(selected, first)).toEqual(second);
    expect(first).toHaveLength(2);
});

test('select all parsial tidak menduplikasi, toggle baris dan halaman kosong aman', () => {
    const selected = toggleSelectedRows([{ id: 1 }], [{ id: 1 }, { id: 2 }]);
    expect(selected.map((row) => row.id)).toEqual([1, 2]);
    expect(toggleSelectedRows(selected, [{ id: 2 }])).toEqual([{ id: 1 }]);
    expect(toggleSelectedRows(selected, [])).toEqual(selected);
});
