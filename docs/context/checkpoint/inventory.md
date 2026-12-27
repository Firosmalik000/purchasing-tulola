# Inventory Checkpoint

## Ownership

Stok per toko, nilai persediaan, standar/minimum, penambahan batch, dan ledger mutasi.
Source: `app/Actions/Inventory/`, `app/Services/CriticalStockService.php`,
model Item/StoreStock/StoreStockStandard/StockBatch/StockMovement,
controller inventory pusat/toko, dan `ConfirmReceipt` sebagai pemicu penerimaan.
Tabel: items, store_stocks, store_stock_standards, stock_batches, stock_movements.
UI: `resources/js/pages/central/inventory/` dan `resources/js/pages/store/inventory/`.

## Implemented current-source capability

### Current working-tree reconciliation — 2026-12-23

- Optimasi performa tanpa mengubah alur/aturan bisnis:
  - `Store::centralStore()` memeriksa `code = 'HO-JKT'` (unique index) lebih dulu sebelum fallback `LIKE`.
  - `CriticalStockService::getSummaryForUser()` diubah ke SQL `LEFT JOIN` (tanpa hidrasi seluruh model `Item`), dan `CentralDashboardController` membagikan hasilnya ke `HandleInertiaRequests` via `$request->attributes` agar tidak berjalan 2×.
  - `InventoryController::index()` memakai `Store::centralStore()`, rentang timestamp penuh (mengganti `whereDate`), `LEFT JOIN` untuk filter status stok, serta pagination grup mutasi di SQL sebelum eager-load.
  - `CentralStockAvailability::available()` memakai `SUM` + `GROUP BY` pada jalur baca (`$lock = false`), sambil mempertahankan query `lockForUpdate()` saat transaksi reservasi/approval (`$lock = true`).
  - `InventoryController::index()` mengubah `allItems` dan `suppliers` ke `Inertia::optional()`; UI memuatnya saat drawer *Tambah Stok* dibuka serta menambahkan `only: ['items', 'movements', 'filters']` pada perpindahan tab. `ItemController` membatasi kolom `categories`/`units`, `PurchaseOrderController` mengganti `whereDate('order_date', ...)` menjadi range langsung, `reports/index.tsx` memakai `only: ['report', 'filters']`, dan `manage-passkeys.tsx` memakai `only: ['passkeys']`.
- Drawer *Sesuaikan Stok Barang* di `/central/inventory` dirapikan menjadi 2 mode: `+ Tambah Stok` (`STOCK_IN`, `increment: true`, `min:1`) dan `= Set Stok Opname` (`CORRECTION`, `MANUAL_UPDATE`, `OPENING_BALANCE`, `OTHER`), lengkap dengan ringkasan live `Saat Ini`, `Perubahan`, dan `Stok Akhir`. Jenis tidak valid (`ORDER_RECEIVED`, `DISTRIBUTION_OUT`) dihapus dari drawer dan tetap di filter riwayat mutasi. `UpdateStoreStockRequest` mengizinkan `STOCK_IN` (`min:1`) dan `InventoryController::updateStock` meneruskan `increment: $type === STOCK_IN`.
- Tab `history` (`Riwayat Transaksi Stok`) di `/central/inventory` diubah dari `Timeline` menjadi datatable (`Table` + `DataTableRow` + `PaginationLinks`) dengan kolom `#`, `Referensi & Tanggal`, `Barang & SKU`, `Tipe`, `Perubahan` (`sebelum → sesudah` untuk mutasi tunggal), `Alasan & Oleh`, dan aksi `Detail Transaksi`. Import `Timeline` yang tak terpakai dihapus.
- Verifikasi drawer stok: `InventoryManagementTest` 16 passed / 151 assertions, Pint passed, `request-form.test.tsx` 21 passed / 97 expect() calls.
- Verifikasi terarah: 54 test / 1545 assertions lulus (batch 1) dan 53 test / 1474 assertions lulus (batch 2: `InventoryManagementTest`, `MasterDataManagementTest`, `InternalPurchasingWorkflowTest`, `ManagementReportTest`), `bun run check` (`tsc --noEmit`) lulus, Pint lulus, `git diff --check` lulus. Belum menjalankan `composer ci:check` penuh atau `bun run build`.

### Current working-tree reconciliation — 2026-11-29

- Gate koreksi nama: composer ci:check exit 0; 217 feature / 2883 assertions dan
  63 frontend / 245 assertions lulus, TypeScript/Pint lulus, PHPStan 0 error.
  Build lulus (2379 modul / 7,10 detik). Pencarian branding, validator strict,
  tautan lokal dan git diff --check lulus; tidak ada email nyata dikirim.


- Koreksi nama dari pemilik: identitas dokumen PDF/Excel/CSV dan undangan email
  cukup Tulola/TULOLA; nama badan usaha tetap PT. Napak Tilas Seni. Placeholder
  email memakai contoh.com. Tidak ada alamat akun operasional yang diubah.

- Gate Excel final: `composer ci:check` exit 0; 217 feature / 2883 assertions,
  63 frontend / 245 assertions lulus tanpa gagal/skip; TypeScript/Pint lulus,
  PHPStan 0 error. `bun run build` exit 0: 2379 modul / 7,29 detik.
- Tiga checkpoint strict, tautan lokal, whitespace dan review diff lulus.
- Empat belas fixture XLSX dirender dan XML cetaknya diperiksa; nama panjang,
  nol baris, valuasi dan kontrak filter tercakup. [Bukti Excel](../../excel-audit.md).

- Excel inventory memakai total_value authoritative seperti PDF, total kosong nol tanpa circular reference, kategori/status serta pengesahan tercantum. Format/cetak mengikuti ExcelDocument bersama. Lihat [hasil Excel](../../excel-audit.md).


- Gate pemindahan final: composer ci:check exit 0; 214 feature / 2817 assertions,
  63 frontend / 245 assertions lulus tanpa gagal/skip, TypeScript/Pint lulus dan
  PHPStan 0 error. Build exit 0: 2379 modul / 9,26 detik.

- Seluruh template Blade PDF/cetak dipusatkan ke `resources/views/pdf/`:
  layout, header, footer, context, management, inventory-stock dan order.
  Seluruh keluaran PDF tetap melalui `app/Services/PdfDocument.php`; referensi
  view controller/service dan assertion test disesuaikan. Layout/data tetap.
  Verifikasi pemindahan pada [hasil PDF](../../pdf-audit.md).

- Gate PDF final: composer ci:check exit 0; 214 feature / 2817 assertions dan
  63 frontend / 245 assertions lulus, TypeScript/Pint lulus, PHPStan 0 error.
  Build lulus (2379 modul / 7,47 detik). 17 sampel PDF diperiksa header/footer
  per halaman serta layout kosong/panjang; QA operator/printer belum dilakukan.
  Bukti dan batas pada [hasil PDF](../../pdf-audit.md).

- KPI ekspor inventory kini dihitung setelah filter; pencarian SKU/nama dan standar toko nol mengikuti layar. Kategori/status tampil pada konteks, kolom Standar Toko tersedia dan PDF memakai header/footer bersama. Lihat [hasil PDF](../../pdf-audit.md).

- Filter rentang riwayat mutasi pusat memakai DateRangePicker bersama. Hidden
  date_from/date_to tetap digunakan FormData handler dan dipertahankan saat pindah
  tab/filter/ekspor; jenis mutasi, query pagination dan backend tidak berubah.
- Gate date range: composer ci:check exit 0, 210 feature / 2751 assertions,
  63 frontend / 245 assertions lulus tanpa gagal/skip; TypeScript/Pint lulus,
  PHPStan 0 error. Bukti dan batas QA pada
  [filter date range](../../development.md#filter-date-range--2026-11-29).
- Gate final timeline: composer ci:check exit 0; 210 feature / 2751 assertions,
  59 frontend / 229 assertions lulus tanpa gagal/skip; TypeScript/Pint lulus,
  PHPStan 0 error. Build 2377 modul / 7.30 detik lulus. Checkpoint strict,
  62 tautan lokal dan git diff --check lulus.
- Tab Riwayat Transaksi Stok kini timeline, mempertahankan waktu, tipe, jumlah,
  item/SKU, supplier, alasan, aktor, referensi/batch, filter serta pagination server.
  Detail Transaksi tetap membuka drawer rincian saldo/biaya. QA Chrome mobile 375 px:
  20 event halaman aktif, scrollWidth=clientWidth 278 px; klik detail membuka saldo
  sebelum/perubahan/akhir. Tidak ada mutasi aplikasi pada tugas ini.
- Bukti pemeriksaan dan batas QA pada
  [timeline riwayat operasional](../../development.md#timeline-riwayat-operasional--2026-11-29).
- Helper penjelas alarm/target stok yang mengulang label dihapus. Nilai
  minimum/standar, validasi, warning kekurangan stok dan identitas item tetap.
  Penerimaan menggunakan modal konfirmasi global sebelum submit; perhitungan
  reservasi/mutasi tidak diubah dan tetap diuji pada suite backend.
- Gate final modal global: composer ci:check exit 0; 207 feature / 2720 assertions,
  55 frontend / 206 assertions lulus tanpa gagal/skip; TypeScript/Pint lulus,
  PHPStan 0 error. Build 2375 modul / 7.59 detik lulus. Bukti dan batas QA pada
  [modal konfirmasi global](../../development.md#modal-konfirmasi-global--2026-11-29).
- Drawer inventory mengikuti footer bersama: Tutup di kiri, simpan di kanan,
  tombol membungkus baris saat sempit. QA tambah stok kolektif pada 320 px lulus
  (scrollWidth footer sama dengan clientWidth); dibuka/ditutup tanpa simpan.
  Drawer saldo/standar/riwayat memakai primitive yang sama; belum semuanya dibuka
  ulang di browser. Ekspor toolbar di luar drawer tetap pada tempatnya.
- Verifikasi footer global: composer ci:check exit 0, 207 feature / 2720 assertions,
  52 frontend / 199 assertions, tanpa gagal/skip; TypeScript/Pint lulus, PHPStan
  0 error. Build 2374 modul / 7.83 detik lulus. Bukti dan batas QA pada
  [footer drawer global](../../development.md#footer-drawer-global--2026-11-29).
- Gate final drawer PR: composer ci:check exit 0, 207 feature test / 2720
  assertions dan 48 frontend test / 188 assertions lulus tanpa gagal/skip;
  TypeScript/Pint lulus, PHPStan 0 error. Build lulus (2373 modul / 11.08 detik).
  Checkpoint purchasing/inventory strict, 34 tautan lokal dan git diff --check lulus.
- Approval PR kini membandingkan stok tersedia pusat dengan total jumlah diminta
  per barang, bukan jumlah kirim pilihan reviewer. Satu kekurangan memblokir seluruh
  approval; cadangan PR sendiri dikecualikan, cadangan PR/order lain tetap dihormati.
  Pusat/saldo hilang dianggap nol. Perhitungan reservasi, valuasi dan receipt tetap.
  Keputusan pengguna dan bukti ada pada [checkpoint purchasing](purchasing.md)
  serta [verifikasi drawer PR](../../development.md#drawer-pr-timeline-stok-dan-order--2026-11-29).
- Gate akhir audit lulus: composer ci:check mencakup 203 feature test /
  2683 assertions, 48 frontend test / 188 assertions, TypeScript/Pint lulus dan
  PHPStan 0 error. bun run build lulus (2373 modul, 16.47 detik). Tidak ada test
  gagal/skip pada run akhir. Empat checkpoint strict dan git diff --check lulus.
- Audit lintas menu dilanjutkan dan seluruh temuan yang direproduksi diperbaiki:
  navigasi asal drawer bank, filter/alokasi laporan, metadata/dua paginator, rekap
  bank, pilihan lintas halaman, state error PO/receipt dan konteks/total Excel.
  Pemilih katalog memperbaiki kontrol Reset bersarang, payload disabled serta
  urutan keyboard; tujuan order konsolidasi menampilkan semua toko unik.
- Cakupan per menu, bukti browser, test otomatis dan pekerjaan yang belum terbukti
  dicatat pada [matriks audit UI](../../ui-audit.md). Login PIC demo A berhasil,
  tetapi daftar PR 403 karena belum ditugaskan ke toko aktif; penugasan tidak diubah.
  QA browser PIC lengkap, pengaturan akun dan PDF visual tetap pending.

### Current working-tree reconciliation — 2026-11-27

- Klik baris stok pusat membuka drawer penyesuaian stok yang sudah ada; klik
  riwayat membuka drawer detail mutasi. Stok toko belum memiliki detail/edit stok,
  sehingga klik baris membuka drawer create PR dengan konteks toko terpilih.
  Tombol menu aksi di dalam baris tetap bekerja sendiri.
- Bukti verifikasi klik baris, batas QA dan hasil build/CI dicatat di
  [panduan pengembangan](../../development.md#klik-baris-dan-drawer--2026-11-27).

- Empat panel pusat (tambah stok kolektif, penyesuaian saldo, standar minimum,
  detail transaksi tambah stok) memakai drawer global dengan header/footer tetap
  dan body scroll. Payload, valuasi, policy, transaksi/locking dan audit stok tetap.
- QA Chrome membuka tambah stok kolektif, memeriksa area body/footer dan kepemilikan
  tombol submit, lalu menutup tanpa menyimpan. Panel inventory lain belum diuji
  interaksi browser. CI lulus: 194 feature test / 1702 assertions, 19 frontend test /
  76 assertions, PHPStan 0 error dan Pint/TypeScript/build lulus.
- Tidak ada dependensi/schema baru, migrasi/seeding, perubahan database aplikasi,
  commit/push atau deployment. [Bukti verifikasi](../../development.md#drawer-global--2026-11-27).

### Current working-tree reconciliation — 2026-11-06

Pengguna meminta commit dan push seluruh perubahan working tree, termasuk
perubahan lokal yang sebelumnya dipertahankan. Persiapan hanya merapikan whitespace
pada CSS welcome dan halaman inventory; tidak mengubah aturan bisnis, schema,
dependensi atau data aplikasi. Kemampuan aktual modul mengikuti rekonsiliasi
2026-11-05 di bawah. Hasil preflight akhir dicatat pada panduan pengembangan.


### Current working-tree reconciliation — 2026-11-05

Input tanggal riwayat stok pusat kini memakai komponen bersama `DateInput`:
tampilan DD/MM/YYYY dan nilai form YYYY-MM-DD. Query rentang, perhitungan stok,
valuasi dan ledger tidak diubah. Tidak ada schema/dependensi atau mutasi database
aplikasi. Bukti pengujian komponen/payload tercatat pada checkpoint platform.

Baseline pertama dilanjutkan dengan perbaikan teknis: metadata kuantitas PR,
order, alokasi dan receipt diselaraskan dengan cast integer aktual. Query filter
stok menggunakan parameter binding dan satu nilai status yang sudah dinormalisasi.
Perhitungan saldo/valuasi tidak berubah. Hasil pemeriksaan terbaru tercatat pada
baseline bersama.

`LocalStockSeeder` ditambahkan dan dijalankan atas permintaan pengguna pada MySQL
lokal 2026-11-05: 64 saldo dan 64 mutasi baru; HO-JKT 32 item / 6400 unit,
Pacific Place 32 item / 304 unit. Saldo cabang terbagi rata ke 0, 3, 10 dan 25.
Seeder membuat saldo/standar yang belum ada, mempertahankan master item serta
saldo lama, dan mengecualikan kode DEMO. Tidak ada migrasi atau penghapusan data.

Instruksi pengguna berikutnya mengganti batas stok kurang: permintaan kini
mencadangkan stok sejak `SUBMITTED` melalui `CentralStockAvailability`, dan
`ConfirmReceipt` menolak penerimaan ketika stok fisik pusat tidak cukup. Pemeriksaan
jumlah per item dan row lock dilakukan sebelum membuat receipt atau mutasi, dalam
transaksi yang sama. Tidak ada mutasi database aplikasi pada tugas reservasi.

Pengujian lanjutan memperluas regresi reservasi menjadi 13 skenario / 159 assertions
yang lulus. Rollback diverifikasi untuk approval/penerimaan banyak item, agregasi
beberapa alokasi barang yang sama, serta saldo pusat yang hilang. Pengujian
memastikan tidak ada receipt, saldo cabang, mutasi atau audit sukses yang tertulis
ketika transaksi ditolak. Kode produksi tidak diubah pada perluasan pengujian ini.
CI terbaru lulus dengan 193 test / 1697 assertions, 0 gagal/skip, TypeScript/Pint
lulus, PHPStan 0 error dan build frontend berhasil. Uji tetap SQLite in-memory;
pengajuan serentak di MySQL serta browser belum diverifikasi.

Review sebelum push menutup jalur perubahan cadangan melalui edit draft terlambat:
action draft mengambil row lock dan memeriksa status terbaru sebelum mengganti
item PR. Regresi membuktikan jumlah 2 yang sudah diajukan tidak bisa ditimpa 99
lewat model draft kedaluwarsa. Suite reservasi menjadi 14 test / 164 assertions
yang lulus; saldo/ledger aplikasi tidak dimutasi pada tugas review ini.

Verifikasi final review: 194 feature test / 1702 assertions dan 9 frontend test /
26 assertions lulus, tanpa gagal/skip. TypeScript/Pint/PHPStan dan build lulus;
tidak ada commit/push atau perubahan database aplikasi.

### Operational capabilities

- `UpdateStoreStock` mendukung set, increment, decrement dengan transaksi dan row lock; setiap perubahan mencatat kuantitas/nilai sebelum-sesudah pada `StockMovement`.
- Valuasi memakai biaya input, rata-rata sebelumnya, atau harga master sesuai implementasi; rata-rata hasil pembagian dibulatkan menjadi integer.
- `BulkAddStoreStock` dan `StockBatch` mencatat batch penambahan; `UpdateStoreStockStandard` mengelola standar toko.
- `ConfirmReceipt` menambah stok item `STOCK` ke toko penerima dan, bila relevan, mengurangi stok pusat sebagai `DISTRIBUTION_OUT`.
- Pengajuan memakai stok bebas sesudah dikurangi PR diajukan dan outstanding order aktif. Saldo fisik tetap sampai penerimaan. Penolakan, approval parsial dan pembatalan draft order membebaskan cadangan terkait.
- Critical-stock service dan laporan inventory memakai standar/minimum untuk indikator stok.
- Seeder stok manual hanya untuk local/testing; idempotensi, audit/valuasi, perlindungan master, pengecualian DEMO/inactive, dan penolakan production diuji pada `LocalStockSeederTest`.

## Intentionally unimplemented or unapproved behavior

- Kuantitas/nilai uang dan metode valuasi tetap integer; perubahan reservasi tidak mengubah schema atau dependensi.
- Item `SPECIAL` tidak otomatis diperlakukan sebagai stok oleh `ConfirmReceipt`.
- Rekonstruksi stok historis dan koreksi otomatis data lama yang sudah kelebihan alokasi belum diimplementasikan. Permintaan/order lama langsung ikut dihitung sebagai cadangan dan stok tersedia dibatasi minimum nol.

## Approved invariants and boundaries

Kontrak aktual: kuantitas dan nilai uang menggunakan integer (lihat cast model
serta migrasi `2026_10_09_010000_convert_quantities_and_money_to_integers.php`).
Jangan menerapkan contoh decimal dari skill generik ke proyek ini.

`UpdateStoreStock` memperbarui saldo dan ledger dalam transaksi yang sama.
Decrement generik tetap menggunakan `max(0, previous - qty)`. Pilihan awal pengguna
untuk mempertahankan penerimaan cabang penuh ketika stok pusat kurang telah
digantikan instruksi baru pada 2026-11-05: cadangkan stok sejak pengajuan dan cegah
kelebihan distribusi. `ConfirmReceipt` kini memeriksa stok fisik pusat dengan lock
dan menolak seluruh transaksi bila kurang; tidak ada stok toko atau ledger parsial.
Reservasi tidak mencatat perpindahan fisik; ledger baru berubah saat penerimaan.
Penerimaan `SPECIAL` tidak memutasi ledger stok seperti `STOCK`.
Mutasi stok memerlukan policy/gate server; akses baca tidak memberikan hak edit.

## Evidence level and environment

Hasil pemeriksaan bersama ada pada [baseline verifikasi](../../development.md#baseline-verifikasi-2026-11-05).
Test relevan: `Central/InventoryManagementTest.php`,
`Central/InventoryStockReportTest.php`, `Store/IncomingOrderReceivingTest.php`,
`InternalPurchasingWorkflowTest.php`, dan `LocalDashboardSimulationTest.php`
di bawah `tests/Feature/`. Perilaku concurrency di database deployment belum diuji.

`StockReservationTest.php` memverifikasi penerimaan parsial, pengurangan saldo
pusat yang tepat, pembatasan pengajuan atas sisa cadangan, rollback saat stok
kurang, dan stok bebas setelah restock/penerimaan lengkap. CI implementasi awal: 185 test lulus,
1594 assertions, tanpa skip/gagal; Pint, PHPStan, TypeScript dan build lulus.

## Deployment and manual-QA status

Seeder stok manual telah dijalankan dan ringkasan saldo lokal diverifikasi.
Tidak ada migrasi, deployment atau perubahan database produksi. Pengguna akan
melakukan QA manual; penerimaan operator belum dicatat.

## Unresolved owner decisions

Tidak ada keputusan reservasi yang masih ditunggu: pengguna meminta pemblokiran
sejak pengajuan meskipun belum disetujui. Saldo operasional lama, kemungkinan
kelebihan alokasi historis, dan QA deployment tetap belum diverifikasi.

## Immediate next action

QA operator workbook final di Microsoft Excel/printer yang dipakai pengguna;
periksa keterbacaan laporan 13 kolom. [Bukti lokal](../../excel-audit.md).

QA operator dokumen PDF final dengan data operasional dan printer pengguna;
verifikasi fixture/render lokal pada [hasil PDF](../../pdf-audit.md).

Lanjutkan QA timeline mutasi stok lintas filter/halaman dan rincian batch pada
mobile, tanpa mengubah saldo untuk sekadar pemeriksaan tampilan.

Verifikasi visual state stok kurang pada data QA terkontrol; lanjutkan QA operator
drawer dengan sesi PIC toko: create/edit PR, validasi,
upload multipart, refresh/Back serta penerimaan; sertakan skenario reservasi dua
toko pada MySQL tanpa reset atau koreksi data otomatis.
