# Peta modul untuk penelusuran terarah

Baca checkpoint pemilik, lalu buka hanya source/test untuk alur yang diubah.
Semua path pada tabel relatif terhadap root repositori.

| Alur | Backend utama | Frontend utama | Test awal |
| --- | --- | --- | --- |
| Draft/submit PR toko | `Http/Controllers/Store/PurchaseRequestController`, `Http/Requests/Store/SavePurchaseRequestRequest`, `Actions/Requests/`, `Policies/PurchaseRequestPolicy` | `pages/store/requests/`, `features/purchase-requests/` | `Store/PurchaseRequestManagementTest`, `StockReservationTest`, `tests/Frontend/request-form.test.tsx` |
| Review PR pusat | `Http/Controllers/Central/PurchaseRequestController`, `Actions/Requests/`, `Policies/PurchaseRequestPolicy` | `pages/central/requests/` | `Central/PurchaseRequestProcessingTest`, `Central/WorkflowStateAuthorizationTest` |
| Bank dan order | `Http/Controllers/Central/BankRequestController`, `Http/Controllers/Central/PurchaseOrderController`, `Actions/Orders/`, `Policies/PurchaseOrderPolicy` | `pages/central/bank-requests/`, `pages/central/orders/` | `Central/BankRequestTest`, `InternalPurchasingWorkflowTest` |
| Penerimaan | `Http/Controllers/Store/IncomingOrderController`, `Http/Requests/Store/ConfirmReceiptRequest`, `Actions/Receipts/`, `Policies/ReceiptPolicy` | `pages/store/incoming/` | `Store/IncomingOrderReceivingTest`, `StockReservationTest` |
| Inventory | `Http/Controllers/Central/InventoryController`, `Actions/Inventory/`, `Services/CentralStockAvailability`, `Policies/InventoryPolicy` | `pages/central/inventory/`, `pages/store/inventory/` | `Central/InventoryManagementTest`, `StockReservationTest` |
| Master/toko/pengguna | Controller `Central`, `Actions/MasterData/`, `Actions/Stores/`, policy terkait | `pages/central/items/`, `stores/`, `users/`, `suppliers/` | `Central/MasterDataManagementTest`, `Central/StoreManagementTest`, `Central/StoreUserManagementTest` |
| Laporan/dashboard | `Http/Controllers/Central/ManagementReportController`, `Actions/Reports/`, `Services/InventoryStockReportService` | `pages/central/reports/`, `features/reports/`, halaman dashboard | `Central/ManagementReportTest`, `Central/InventoryStockReportTest`, `DashboardTest` |

Path backend berawalan `app/`, frontend `resources/js/`. Path test frontend sudah
ditulis lengkap dari root. Test PHP berada di
`tests/Feature/` dengan akhiran `.php`; test frontend di `tests/Frontend/`.
Route utama: `routes/web.php`; auth/pengaturan juga memakai `routes/settings.php`.

## Batas pembacaan frontend

- `pages/`: entry Inertia, props server, state halaman, submit dan layout.
- `features/purchase-requests/`: bagian form PR khusus fitur dan tipe lokalnya.
  Ubah kartu stok tanpa perlu membaca JSX kartu khusus, dan sebaliknya.
- `components/common/data-table-row.tsx` mengatur klik/keyboard baris dan isolasi
  tombol, tautan, checkbox serta menu. Hubungkan `onOpen` ke drawer modul; laporan
  memasok `detailFields` dari kolom aktif untuk drawer hanya-baca.
- Drawer bersama ada di `components/common/drawer.tsx`, route drawer/latar daftar
  di `page-drawer.tsx`, dan mode detail/edit field di `record-fields.tsx`.
- `features/reports/`: komponen katalog/filter/tabel/rekap dan formatter khusus laporan.
- `components/ui/table.tsx`: primitive tabel bersama; `components/common/table-state.tsx`
  mengatur loading/error/kosong.
- `components/ui/`: primitive bersama; `components/common/`: komponen lintas halaman.
- `hooks/` dan `lib/`: perilaku React bersama dan helper murni. Helper stok saat ini
  tetap di `lib/stock-request-quantity.ts` karena juga digunakan di luar form.
- `routes/`, `actions/`, `wayfinder/`: hasil generator; telusuri route PHP sumbernya.

Cari simbol/path dengan `rg` sebelum membuka file penuh. Jangan membaca generated
code, build, dependency atau arsip secara massal. Test terarah untuk iterasi;
jalankan gate sesuai cakupan pada [panduan pengembangan](../development.md).

- `components/common/data-table.tsx`: tabel data berpagination lokal;
  `pagination-links.tsx` mendukung adapter server maupun callback lokal. Model rentang
  di `lib/pagination.ts`; query ekspor resmi di `features/reports/report-query.ts`.

## Template PDF dan cetak

Seluruh template Blade dokumen berada di `resources/views/pdf/`: `layout`,
`header`, `footer`, `context`, `management`, `inventory-stock` dan `order`.
Service `app/Services/PdfDocument.php` adalah renderer Dompdf bersama seluruh
endpoint PDF. Endpoint cetak HTML memakai template Blade yang sama.

## Ekspor Excel

`app/Services/ExcelDocument.php` memiliki format workbook bersama (logo, metadata,
kolom, angka, wrap/tinggi baris, freeze/filter, ringkasan/pengesahan dan cetak).
`ExportManagementReportToExcel`, `InventoryStockReportService` dan
`BankRequestExportService` hanya memasok data dokumen; CSV tetap di service modul.
Regresi awal: `ExcelDocumentTest`, `Central/ManagementReportTest`,
`Central/InventoryStockReportTest` dan `Central/BankRequestTest`.
