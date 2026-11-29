import { expect, test } from 'bun:test';
import { drawerIndexUrl, isDrawerParent } from '../../resources/js/components/common/page-drawer';

test('drawer PR mengenali Bank Permintaan sebagai asal tanpa kehilangan query', () => {
    expect(isDrawerParent('central/requests/show', '/central/bank-requests?store_id=2&page=3')).toBe(true);
    expect(isDrawerParent('store/requests/show', '/store/bank-requests?store_id=2&page=3')).toBe(true);
});

test('drawer memakai fallback yang aman untuk URL langsung dan menolak asal lintas modul', () => {
    expect(drawerIndexUrl('central/orders/show')).toBe('/central/orders');
    expect(isDrawerParent('central/orders/show', '/central/orders?status=DRAFT&page=2')).toBe(true);
    expect(isDrawerParent('central/orders/show', '/central/items')).toBe(false);
    expect(isDrawerParent('store/requests/show', '/central/bank-requests')).toBe(false);
    expect(isDrawerParent('central/requests/show', 'https://evil.test/central/requests')).toBe(false);
    expect(drawerIndexUrl('central/reports/index')).toBeNull();
});
