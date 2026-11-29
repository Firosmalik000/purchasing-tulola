import { beforeEach, expect, mock, test } from 'bun:test';
import React from 'react';
import { renderToStaticMarkup } from 'react-dom/server';

let formProps: Record<string, unknown>;
const showError = mock(() => {});

mock.module('sonner', () => ({ toast: { error: showError } }));
mock.module('@inertiajs/react', () => ({
    Form: (props: Record<string, unknown>) => {
        formProps = props;
        const children = props.children;
        return <form>{typeof children === 'function'
            ? children({ processing: false, errors: {} })
            : children as React.ReactNode}</form>;
    },
    Head: () => null,
    usePage: () => ({ url: '/store/requests', props: {} }),
    Link: ({ children, href }: { children: React.ReactNode; href: string }) => <a href={href}>{children}</a>,
    router: {},
    useForm: (data: Record<string, unknown>) => ({ data, errors: {}, processing: false, setData: () => {}, transform: () => {}, post: () => {}, put: () => {}, reset: () => {}, clearErrors: () => {} }),
}));

const { default: RequestForm } = await import('../../resources/js/pages/store/requests/form');
const { default: CentralRequestIndex } = await import('../../resources/js/pages/central/requests/index');

beforeEach(() => showError.mockClear());

function renderForm(available: number, requested: number) {
    return renderToStaticMarkup(<RequestForm
        embedded
        stores={[{ id: 1, code: 'A', name: 'Store A' }]}
        selectedStoreId={1}
        items={[{ id: 1, name: 'Item', sku: 'ITEM', central_stock: available }]}
        units={[]}
        purchaseRequest={{ id: 1, number: 'REQ/1', store_id: 1, required_date: null, notes: null,
            items: [{ id: 1, type: 'STOCK', item_id: 1, name: null, description: null, sample_image_url: null, unit_id: 1, requested_quantity: requested, required_date: null, reason: null }] }}
    />);
}

test('stok nol menghasilkan input hanya-baca kosong dan onBefore membatalkan pengajuan', () => {
    const html = renderForm(0, 2);
    const input = html.match(/<input[^>]*name="stock_items\[0\]\[requested_quantity\]"[^>]*>/)?.[0] ?? '';
    expect(input).toContain('readOnly=""');
    expect(input).toContain('max="0"');
    expect(input).toContain('value=""');
    expect((formProps.onBefore as () => boolean)()).toBe(false);
    expect(showError).toHaveBeenCalledTimes(1);
    expect(formProps.onSubmit).toBeUndefined();
});

test('draft dengan jumlah melebihi stok ditampilkan sesuai batas dan boleh diproses', () => {
    const html = renderForm(2, 99);
    const input = html.match(/<input[^>]*name="stock_items\[0\]\[requested_quantity\]"[^>]*>/)?.[0] ?? '';
    expect(input).toContain('max="2"');
    expect(input).toContain('value="2"');
    expect(input).not.toContain('readOnly');
    expect((formProps.onBefore as () => boolean)()).toBe(true);
    expect(showError).not.toHaveBeenCalled();
});

test('filter PR menampilkan DD/MM/YYYY dan mengirim ISO tanpa menukar hari dan bulan', () => {
    const html = renderToStaticMarkup(<CentralRequestIndex
        requests={{ data: [], links: [] }} stores={[]} statuses={[]} types={[]}
        filters={{ store_id: '', status: '', type: '', keyword: '', date_from: '2026-11-01', date_to: '2026-11-30' }}
    />);
    expect(html).toMatch(/name="date_from"[^>]*value="2026-11-01"/);
    expect(html).toMatch(/name="date_to"[^>]*value="2026-11-30"/);
    expect(html).toContain('01/11/2026 – 30/11/2026');
    expect(html).toContain('Rentang tanggal:');
    expect(formProps.transform).toBeUndefined();
});

test('edit PR khusus mempertahankan identitas baris, tanggal ISO dan upload multipart', () => {
    const html = renderToStaticMarkup(<RequestForm
        embedded
        stores={[{ id: 1, code: 'A', name: 'Store A' }]}
        selectedStoreId={1}
        items={[]}
        units={[{ id: 1, name: 'Piece', symbol: 'pcs' }]}
        purchaseRequest={{ id: 7, number: 'REQ/7', store_id: 1,
            required_date: '2026-11-27', notes: 'Display',
            items: [{ id: 42, type: 'SPECIAL', item_id: null, name: 'Rak',
                description: 'Rak display', sample_image_url: '/sample.webp', unit_id: 1,
                requested_quantity: 3, required_date: '2026-11-28', reason: 'Pengganti' }] }}
    />);
    expect(formProps.action).toBe('/store/requests/7');
    expect(formProps.method).toBe('post');
    expect(formProps.encType).toBe('multipart/form-data');
    expect(html).toMatch(/name="_method"[^>]*value="put"/);
    expect(html).toMatch(/name="special_items\[0\]\[existing_item_id\]"[^>]*value="42"/);
    expect(html).toMatch(/name="special_items\[0\]\[required_date\]"[^>]*value="2026-11-28"/);
    expect(html).toContain('value="28/11/2026"');
    expect(html).toContain('name="special_items[0][sample_image]"');
    expect(html).toContain('src="/sample.webp"');
    expect((formProps.onBefore as () => boolean)()).toBe(true);
});

test('detail PR memakai field yang sama tanpa input atau form dan mempertahankan jumlah historis', () => {
    const html = renderToStaticMarkup(<RequestForm embedded readOnly
        stores={[{ id: 1, code: 'A', name: 'Store A' }]} selectedStoreId={1}
        items={[{ id: 1, name: 'Item Historis', sku: 'ITEM', central_stock: 0 }]}
        units={[{ id: 1, name: 'Piece', symbol: 'pcs' }]}
        purchaseRequest={{ id: 7, number: 'REQ/7', store_id: 1, required_date: '2026-11-27', notes: 'Display',
            items: [
                { id: 1, type: 'STOCK', item_id: 1, name: null, description: null, sample_image_url: null, unit_id: 1, requested_quantity: 99, required_date: null, reason: null },
                { id: 42, type: 'SPECIAL', item_id: null, name: 'Rak Khusus', description: 'Rak display', sample_image_url: '/sample.webp', unit_id: 1, requested_quantity: 3, required_date: '2026-11-28', reason: 'Pengganti' },
            ] }}
    />);
    expect(html).not.toMatch(/<(input|select|textarea|form|button)\b/);
    expect(html).toContain('Item Historis');
    expect(html).toContain('>99</p>');
    expect(html).toContain('Rak Khusus');
    expect(html).toContain('27/11/2026');
    expect(html).toContain('28/11/2026');
    expect(html).toContain('Piece');
    expect(html).toContain('src="/sample.webp"');
});

test('field reusable menampilkan label pilihan, nol, status dan menyembunyikan payload pada detail', async () => {
    const { RecordView, RecordForm, RecordInput, RecordSelect, RecordCheckbox, RecordTextarea } = await import('../../resources/js/components/common/record-fields');
    const html = renderToStaticMarkup(<RecordView readOnly><RecordForm action="/unused" method="put">
        <RecordInput name="cost" defaultValue={0} />
        <RecordInput name="secret" type="hidden" value="hidden-payload" />
        <RecordSelect defaultValue={2}><optgroup label="Kategori"><option value={1}>Satu</option><option value={2}>Dua</option></optgroup></RecordSelect>
        <RecordCheckbox defaultChecked={false} />
        <RecordTextarea defaultValue="Alamat toko" />
    </RecordForm></RecordView>);
    expect(html).not.toMatch(/<(input|select|textarea|form|button)\b/);
    expect(html).not.toContain('hidden-payload');
    expect(html).toContain('>0</p>');
    expect(html).toContain('>Dua</p>');
    expect(html).toContain('Nonaktif');
    expect(html).toContain('Alamat toko');
});

test('hanya halaman transaksi detail dan form yang memakai drawer berbasis route', async () => {
    const { drawerIndexUrl } = await import('../../resources/js/components/common/page-drawer');
    expect(drawerIndexUrl('store/requests/form')).toBe('/store/requests');
    expect(drawerIndexUrl('store/requests/show')).toBe('/store/requests');
    expect(drawerIndexUrl('central/requests/show')).toBe('/central/requests');
    expect(drawerIndexUrl('central/orders/show')).toBe('/central/orders');
    expect(drawerIndexUrl('store/incoming/show')).toBe('/store/incoming');
    expect(drawerIndexUrl('central/orders/index')).toBeNull();
    expect(drawerIndexUrl('auth/login')).toBeNull();
});

const { default: ItemIndex } = await import('../../resources/js/pages/central/items/index');
const { default: SupplierIndex } = await import('../../resources/js/pages/central/suppliers/index');
const { default: StoreIndex } = await import('../../resources/js/pages/central/stores/index');
const { default: UserIndex } = await import('../../resources/js/pages/central/users/index');
const { default: CentralInventory } = await import('../../resources/js/pages/central/inventory/index');
const { default: CentralBank } = await import('../../resources/js/pages/central/bank-requests/index');
const { default: CentralOrders } = await import('../../resources/js/pages/central/orders/index');
const { default: StoreInventory } = await import('../../resources/js/pages/store/inventory/index');
const { default: StoreBank } = await import('../../resources/js/pages/store/bank-requests/index');
const { default: StoreRequests } = await import('../../resources/js/pages/store/requests/index');
const { default: StoreIncoming } = await import('../../resources/js/pages/store/incoming/index');
const emptyPage = { data: [], links: [], total: 0, from: null, to: null, per_page: 25 };
const storeOptions = [{ id: 1, code: 'PP', name: 'Pacific Place' }];
const noFilters = { store_id: '', status: '', type: '', keyword: '', date_from: '', date_to: '' };

for (const [name, element] of [
    ['barang', <ItemIndex items={emptyPage} categories={[]} units={[]} filters={{ search: '' }} />],
    ['supplier', <SupplierIndex suppliers={emptyPage} filters={{ search: '' }} />],
    ['toko', <StoreIndex stores={emptyPage} filters={{ search: '' }} />],
    ['pengguna', <UserIndex auth={{ user: { id: 1 } }} users={emptyPage} stores={[]} roles={[]} />],
    ['inventory pusat', <CentralInventory selectedStoreId={1} items={emptyPage} movements={emptyPage} allItems={[]} suppliers={[]} movementTypes={[]} filters={{ search: '' }} />],
    ['mutasi pusat', <CentralInventory selectedStoreId={1} items={emptyPage} movements={emptyPage} allItems={[]} suppliers={[]} movementTypes={[]} filters={{ search: '', tab: 'history' }} />],
    ['bank pusat', <CentralBank canCreateOrder={false} items={emptyPage} stores={[]} stats={{ total_items: 0, total_quantity: 0, total_stores: 0 }} filters={noFilters} />],
    ['order pusat', <CentralOrders orders={emptyPage} statuses={[]} filters={{ status: '', keyword: '' }} />],
    ['inventory toko', <StoreInventory stores={storeOptions} selectedStoreId={1} items={emptyPage} />],
    ['bank toko', <StoreBank stores={storeOptions} selectedStoreId={1} items={emptyPage} stats={{ pending_items: 0, pending_quantity: 0, ordered_items: 0 }} filters={noFilters} />],
    ['PR toko', <StoreRequests stores={storeOptions} selectedStoreId={1} requests={emptyPage} statuses={[]} filters={{ status: '' }} />],
    ['penerimaan toko', <StoreIncoming stores={storeOptions} selectedStoreId={1} orders={emptyPage} statuses={[]} filters={{ status: '' }} />],
] as const) {
    test(`menu ${name}: hasil kosong aman dan metadata ukuran halaman server tetap sinkron`, () => {
        const html = renderToStaticMarkup(element);
        expect(html).toContain('<main');
        expect(html).not.toContain('NaN');
        expect(html).not.toContain('type="date"');
        if (html.includes('Jumlah baris per halaman')) expect(html).toContain('<option value="25" selected="">25</option>');
    });
}

const { ReportFilterPanel } = await import('../../resources/js/features/reports/components/report-filter-panel');
const reportFixture = { type: 'purchasing-request', title: 'Rekap', description: '', period: '', generated_at: '', is_snapshot: false, rows: [], columns: [], context: {}, summary: [], signatures: {} };
const filterFixture = { report: 'purchasing-request', date_from: '2026-11-30', date_to: '2026-11-01', store_id: null, category_id: null, order_id: null };
test('filter laporan menolak tanggal terbalik tanpa menutup drawer dan snapshot tidak mengirim tanggal tersembunyi', () => {
    renderToStaticMarkup(<ReportFilterPanel report={reportFixture} filters={filterFixture} stores={[]} categories={[]} />);
    expect((formProps.onBefore as () => boolean)()).toBe(false);
    const html = renderToStaticMarkup(<ReportFilterPanel report={{ ...reportFixture, is_snapshot: true }} filters={filterFixture} stores={[]} categories={[]} />);
    expect((formProps.onBefore as () => boolean)()).toBe(true);
    expect(html).not.toContain('name="date_from"');
    expect(html).toContain('name="view"');
});

test('filter laporan mempertahankan cakupan PO dari URL ketika toko atau tanggal diterapkan', () => {
    const html = renderToStaticMarkup(<ReportFilterPanel report={reportFixture} filters={{ ...filterFixture, order_id: 42 }} stores={[]} categories={[]} />);
    expect(html).toContain('name="order_id" value="42"');
});
