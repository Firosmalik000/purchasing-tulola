import { expect, test } from 'bun:test';
import { navigationPathMatches } from '../../resources/js/lib/navigation';

test('drawer detail/create/edit keeps the parent menu active in both portals', () => {
    for (const [target, current] of [
        ['/central/orders', '/central/orders/2'],
        ['/central/requests', '/central/requests/18?review=1'],
        ['/store/requests', '/store/requests/create?store_id=1'],
        ['/store/requests', '/store/requests/3/edit'],
        ['/store/incoming', '/store/incoming/12'],
        ['/central/items', '/central/items?search=A'],
        ['/central/orders/', 'https://purchasing-tulola.test/central/orders/2#items'],
    ]) expect(navigationPathMatches(target, current, true)).toBe(true);
});

test('matching respects path boundaries and exact dashboard/settings navigation', () => {
    expect(navigationPathMatches('/central/orders', '/central/orders-old/2', true)).toBe(false);
    expect(navigationPathMatches('/central/orders', '/store/orders/2', true)).toBe(false);
    expect(navigationPathMatches('/central/requests', '/central/bank-requests', true)).toBe(false);
    expect(navigationPathMatches('/central/orders', '/central/orders/2')).toBe(false);
    expect(navigationPathMatches('/central/dashboard', '/central/dashboard?period=month')).toBe(true);
    expect(navigationPathMatches('/', '/central/orders', true)).toBe(false);
});
