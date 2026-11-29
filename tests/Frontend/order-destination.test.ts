import { expect, test } from 'bun:test';
import { orderDestination } from '../../resources/js/features/orders/order-destination';

test('order konsolidasi menampilkan semua toko unik, bukan hanya alokasi pertama', () => {
    const pp = { code: 'PP', name: 'Pacific Place' };
    const pim = { code: 'PIM', name: 'Pondok Indah Mall' };
    expect(orderDestination([pp, pim, pp], pp)).toEqual({ code: 'PP, PIM', name: 'Pacific Place, Pondok Indah Mall' });
    expect(orderDestination([], pp)).toEqual(pp);
    expect(orderDestination([])).toBeNull();
});
