# Reporting and Dashboard Checkpoint

## Ownership

Dashboard pusat/toko, indikator stok, laporan manajemen, keluaran cetak/PDF/Excel,
serta ekspor inventory dan bank permintaan. Entry point: dashboard controllers,
`ManagementReportController`, `InventoryStockReportService`, `BankRequestExportService`,
`BuildManagementReport`, `ExportManagementReportToExcel`, dan `ManagementReportType`.
UI: halaman dashboard, `central/reports`, komponen dashboard/reports; template
dokumen berada dalam `resources/views/`. Data dibaca dari tabel purchasing/inventory.

## Implemented current-source capability

### Current working-tree reconciliation — 2026-12-23

- Dasar periode laporan dibuat eksplisit tanpa menambah rentang tanggal kedua.
  Metadata report dan konteks dokumen kini menampilkan `Tanggal Order`, `Tanggal
  Permintaan`, `Tanggal Penerimaan`, `Tanggal Mutasi Stok`, `Tanggal Item
  Permintaan`, atau `Snapshot Posisi Stok` sesuai jenis laporan. Header drawer
  menampilkan label tersebut di depan rentang tanggal, sedangkan laporan stok
  tetap menyatakan posisi saat ini.
- Test TypeScript dan `git diff --check` lulus. Test feature belum dapat dijalankan
  karena dependency Composer/vendor pada working tree belum tersedia.

### Current working-tree reconciliation — 2026-12-23

- Optimasi performa tanpa mengubah metrik/filter/alur:
  - `CentralDashboardController` dan `StoreDashboardController` mengganti loop tren 6 bulan (12 `COUNT(*)`) menjadi 2 query agregasi `GROUP BY` bulan (`DATE_FORMAT` MySQL / `strftime` SQLite).
  - `CentralDashboardController` memakai ulang hasil `CriticalStockService` via `$request->attributes` untuk `HandleInertiaRequests`.
  - `BuildManagementReport::stockVsStandard()` membatasi query `StoreStock` ke `store_id` dan `item_id` dari hasil standar stok aktif.
- Verifikasi terarah: 54 test / 1545 assertions lulus (`DashboardTest`, `InventoryManagementTest`, `ManagementReportTest`, `StockReservationTest`), Pint lulus, `git diff --check` lulus.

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

- Seluruh Excel laporan/inventory/bank memakai service ExcelDocument bersama: logo/identitas, metadata/filter, format Rp/integer, wrap/lebar kolom terbatas, header/footer/nomor halaman dan A4 landscape. Temuan audit data/format sudah ditangani; lihat [hasil Excel](../../excel-audit.md).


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

- PDF/cetak laporan, inventory dan order memakai layout/header/footer/context bersama. Deskripsi pengantar dihapus; identitas, waktu WIB dan nomor halaman PDF konsisten. Enam temuan audit ditangani; lihat [hasil PDF](../../pdf-audit.md).

- Filter laporan memakai satu DateRangePicker terkontrol menggantikan dua field.
  Rentang tetap dikirim date_from/date_to ISO, snapshot tetap tanpa filter tanggal,
  validasi server dan guard tanggal terbalik tetap. QA memilih 1–10 November 2026
  memperbarui laporan dan tautan PDF mempertahankan rentang yang sama.
- Gate date range: composer ci:check exit 0, 210 feature / 2751 assertions,
  63 frontend / 245 assertions lulus tanpa gagal/skip; TypeScript/Pint lulus,
  PHPStan 0 error. Bukti dan batas QA pada
  [filter date range](../../development.md#filter-date-range--2026-11-29).
- Cetak/PDF/Excel dalam drawer laporan dipindah ke dropdown Dokumen di atas body
  melalui DocumentActions bersama order. Query filter dan perilaku tab/unduh tetap;
  footer hanya Tutup di kiri. QA rekap pada 320 px: ArrowDown membuka menu dengan
  Cetak, Unduh PDF dan Unduh Excel; tidak menjalankan keluaran dokumen.
- Verifikasi footer global: composer ci:check exit 0, 207 feature / 2720 assertions,
  52 frontend / 199 assertions, tanpa gagal/skip; TypeScript/Pint lulus, PHPStan
  0 error. Build 2374 modul / 7.83 detik lulus. Bukti dan batas QA pada
  [footer drawer global](../../development.md#footer-drawer-global--2026-11-29).
- Audit Lighthouse laporan: public/hot menunjuk Vite development, sehingga skor
  kiriman pengguna (53 performance, FCP 5,7 s/LCP 10,6 s, payload 12.670 KiB)
  bukan baseline build production. Aset production lokal diaktifkan dengan
  memindahkan marker hot ke backup sementara; restart bun run dev mengaktifkan HMR.
- Font Instrument Sans yang tidak dipakai CSS dihapus dari konfigurasi dan Blade.
  Tailwind hanya memindai source JS/views dan pagination Laravel. Meta description
  tersedia pada shell; teks primary/sidebar-primary tema gelap memakai foreground
  gelap agar kontras terhadap biru meningkat (putih sebelumnya sekitar 3,74:1).
- Build final lulus: 2373 modul / 9,86 detik. Closure statis entry app + laporan
  + CSS: 27 JS / 636.944 byte (gzip lokal 205.365), CSS 140.279 byte (gzip 21.433).
  Ini ukuran artefak, bukan transfer browser atau bukti kompresi HTTP aktif.
- HTTP GET /login di luar sandbox: 200, /build/assets/ hadir, @vite/client tidak
  hadir, meta description hadir. Browser laporan pusat mendapat 403 dengan sesi
  PIC toko; audit Lighthouse ulang, LCP aktual, kontras visual dan DOM belum terbukti.
  Dataset laporan tetap dikirim penuh dan pagination lokal tetap berlaku.
- Gate final composer ci:check di luar sandbox lulus: TypeScript/Pint, PHPStan
  0 error, 48 frontend / 188 assertions, 203 backend / 2683 assertions.
  Validator strict, 31 tautan lokal/anchor dan git diff --check lulus.
- Bukti CI dan prosedur pengukuran ulang dicatat pada
  [audit performa](../../development.md#audit-lighthouse-laporan--2026-11-29).

### Current working-tree reconciliation — 2026-11-29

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

### Current working-tree reconciliation — 2026-11-28

- Audit pagination/ekspor 2026-11-28: filter kategori Permintaan per Toko dan
  toko/kategori Laporan Pesanan/Outstanding kini membatasi sumber yang sama.
  Outstanding toko menghitung alokasi dikurangi penerimaan toko itu, bukan seluruh
  PO konsolidasi. Dokumen order menampilkan sumber PR/toko dari alokasi; jalur data
  lama tanpa alokasi memakai PR langsung. order_id diterapkan pada laporan PO dan
  penerimaan. Semua tipe membawa konteks toko/kategori ke layar/cetak/PDF/Excel.
- Excel menambahkan konteks filter, ringkasan total numerik dan pengesahan setelah
  tabel; autofilter tetap hanya rentang baris data. Test awal filter dan metadata
  Excel gagal sebelum perbaikan; suite laporan terarah 13 passed / 519 assertions.
- Bank Permintaan kedua portal kini memasok metadata pagination lengkap. Ukuran
  halaman mutasi inventory mereset movement_page dan page bersama; nilai default
  20 tetap terlihat pada select. Enam test pagination / 24 assertions lulus.

### Current working-tree reconciliation — 2026-11-27

- Gate final `composer ci:check` lulus: 199 feature test / 1823 assertions,
  26 frontend test / 109 assertions; TypeScript/Pint lulus, PHPStan 0 error.
  Percobaan pertama gagal format test baru; Pint memperbaikinya sebelum CI ulang.
  `bun run build` lulus (2371 modul, 16.25 detik). Checkpoint strict, 25 tautan
  lokal/anchor dan git diff --check lulus; diff struktur/pagination/test ditinjau.
- Pagination laporan memakai DataTable global dan PaginationLinks bersama: 15/25/50/100
  baris, navigasi halaman, rentang dan total. Slicing hanya pada tampilan; summary
  serta builder cetak/PDF/Excel tetap seluruh hasil filter. Filter/tipe/respons baru
  mereset halaman; ukuran halaman mereset ke 1; halaman melewati akhir dijepit.
  Query ekspor hanya memuat filter resmi, tanpa page/per_page/view. DataTableRow
  memakai indeks absolut sehingga detail tidak berpindah ke baris halaman lain.
- Verifikasi terarah: TypeScript, 26 test frontend / 109 assertions dan 11 feature
  laporan / 293 assertions lulus. Test meliputi batas pagination, dataset tidak
  termutasi, render 15 baris, callback kontrol, whitelist query ekspor, kedua baris
  cetak/Excel dan total rekap penuh meskipun page=2/per_page=1. Percobaan PHP dalam
  sandbox gagal membaca vendor/autoload.php; pengujian di luar sandbox lulus.
- QA Chrome: 65 baris snapshot menjadi 15 per halaman, lanjut 16–30 tetap 65;
  link Excel tidak berubah. Ukuran 25 mengembalikan halaman 1; Enter membuka detail.
  Filter PP dari halaman 2 kembali 1–15 dari 32 dan ekspor memuat store_id sama.
  Tidak ada error console. PDF diuji kontrak respons, layout PDF tidak diaudit ulang.
  Pagination ini lokal; seluruh dataset hasil filter masih dikirim oleh server.
- Tahap struktur Benson: primitive Table/Header/Body/Row/Head/Cell bersama berada
  di `components/ui/table.tsx`, dipakai halaman operasional dan fitur. State tabel
  loading/error/empty tersedia di `components/common/table-state.tsx`; klik baris
  tetap pada DataTableRow. Komponen khusus laporan dipindah ke
  `features/reports/components`, helper formatter ke `features/reports/report-utils.ts`.
  Entry Inertia dan props backend tetap. TypeScript dan suite lama 19 test lulus;
  dua test primitive/state tambahan lulus (12 assertions). Diff struktur ditinjau.
- Halaman laporan menjadi katalog sembilan kartu tanpa helper description.
  Klik kartu membuka drawer lebar berisi ringkasan, tabel dan pengesahan; halaman
  katalog tidak lagi menampilkan tabel atau sidebar katalog. Filter ditampilkan
  langsung di body dan tombol cetak/PDF/Excel di toolbar drawer yang sama.
  Drawer laporan dibatasi 80vw/maksimum 896px desktop; mobile lebar penuh.
  Spasi header, body, tabel dan ringkasan dirapatkan tanpa drawer filter/aksi tambahan.
- Filter GET mempertahankan state drawer laporan; rentang tanggal terbalik
  dibatalkan di frontend dengan error kolom agar drawer tetap terbuka. Query
  view=report menjaga drawer data terbuka setelah GET filter/reset atau refresh. Validasi
  server tetap berlaku. Label, pesan error dan indikator snapshot dipertahankan;
  helper katalog, banner dan footer layar dihapus. PDF tidak diubah tugas ini.
- QA Chrome: katalog kartu desktop, buka/tutup data, pilihan tipe lain, filter PP,
  snapshot tanpa input tanggal, tautan ekspor mengikuti filter, dan koreksi rentang
  tanggal diperiksa. Viewport 390x844 tidak overflow horizontal; override direset.
  Tidak ada error console atau mutasi transaksi. TypeScript dan 19 test frontend
  lulus; build dan batas verifikasi dicatat pada panduan pengembangan.

- Laporan `purchasing-request` kini berjudul Rekap Distribusi Purchasing; URL/type
  tetap. Default tanpa store_id adalah Semua Toko. Header menampilkan periode,
  cakupan toko, jumlah toko bertransaksi, dokumen PO/PR dan jenis barang, tanpa
  Requisitioner. Teks header membungkus dan tidak lagi terpotong ellipsis.
- Filter toko membatasi baris/alokasi serta metadata; filter kategori dan kombinasi
  toko/kategori juga menghitung hanya PO/PR dengan baris yang benar-benar cocok.
  Rekap kosong tetap menyebut cakupan/periode dan jumlah nol. Kuantitas/nilai stok,
  status nonbatal serta basis periode order_date dipertahankan.
- PDF/cetak menerima context dan kolom yang sama dari builder, termasuk cakupan
  toko; nama file/URL ekspor tetap. Stok pada tabel diberi label Stok Pusat Saat Ini
  agar tidak dianggap saldo historis. Test terarah 10 passed / 267 assertions.
- QA Chrome: Semua Toko menampilkan 3 toko, 7 PO · 8 PR dan total qty 39;
  pilihan PP menampilkan PP — Pacific Place, 1 toko, 1 PO · 1 PR dan qty 2.
  Filter PP juga terbawa pada link PDF/cetak. Tidak ada submit data operasional.
  PDF diuji respons/kontrak, layout PDF akhir belum diperiksa secara visual.
- CI final lulus: 198 feature / 1797 assertions, 19 frontend / 76 assertions;
  PHPStan 0 error, Pint/TypeScript/build lulus. Hasil dan batas verifikasi di
  [rekap cakupan toko](../../development.md#rekap-cakupan-toko--2026-11-27).

- Baris `ReportDataTable` dapat diklik atau dibuka lewat Enter/Spasi untuk drawer
  detail hanya-baca. Label/nilai memakai kolom dan formatter laporan aktif yang
  sama; angka nol, kuantitas dan mata uang tidak dihitung ulang dari DOM.
  Ringkasan serta cetak/ekspor tidak diubah. QA Chrome memeriksa rincian pada
  purchasing-request dan stock-vs-standard, tanpa submit data.
- Bukti verifikasi klik baris, batas QA dan hasil build/CI dicatat di
  [panduan pengembangan](../../development.md#klik-baris-dan-drawer--2026-11-27).

### Current working-tree reconciliation — 2026-11-06

Pengguna meminta commit dan push seluruh perubahan working tree, termasuk
perubahan lokal yang sebelumnya dipertahankan. Persiapan hanya merapikan whitespace
pada CSS welcome dan halaman inventory; tidak mengubah aturan bisnis, schema,
dependensi atau data aplikasi. Kemampuan aktual modul mengikuti rekonsiliasi
2026-11-05 di bawah. Hasil preflight akhir dicatat pada panduan pengembangan.


### Current working-tree reconciliation — 2026-11-05

Panel filter laporan mengganti dua native date input dengan `DateInput` bersama.
Pengguna melihat DD/MM/YYYY; form tetap mengirim YYYY-MM-DD untuk query serta
validasi yang sudah ada. Definisi periode, metrik dan ekspor tidak berubah.
Tidak ada schema/dependensi baru; bukti regresi komponen tercatat pada platform.

Baseline dilanjutkan dengan penyelarasan tipe, penghapusan helper snapshot privat
yang tidak dipakai, keluaran opsi enum berbentuk list, query label toko ekspor
yang menghasilkan satu model, serta penyederhanaan akses data opsional dan
agregasi receipt untuk cetak order. Definisi metrik dashboard dan snapshot stok
tidak berubah. Hasil pemeriksaan terbaru terpusat pada baseline verifikasi.

### Operational capabilities

- Dashboard menerima filter bulan/tahun, tren enam bulan, distribusi status dan top requested items. Dashboard toko membatasi query ke keanggotaan toko.
- Antrean operasional (misalnya PR diajukan/order menunggu) tidak semuanya mengikuti periode analitik; controller menghitung beberapa kartu lintas periode.
- Sembilan tipe laporan: purchasing-request, request-by-store, order, outstanding-order, received-order, stock-by-store, stock-vs-standard, stock-update-history, special-request.
- Laporan stock-by-store dan stock-vs-standard adalah snapshot stok saat ini, bukan rekonstruksi historis periode pilihan.
- Laporan manajemen mendukung tampilan, cetak, PDF dan Excel; inventory pusat juga memiliki CSV. Ekspor Bank Permintaan memiliki Excel/CSV.
- `LocalDashboardDemoSeeder`, `scripts/check-local-dashboard.php` dan feature test menyediakan skenario demo; instruksi operasinya berada di README.

## Intentionally unimplemented or unapproved behavior

- Snapshot stok tidak boleh diklaim sebagai laporan saldo historis.
- Tidak ada pengiriman laporan terjadwal atau integrasi BI baru yang diaktifkan oleh tugas dokumentasi ini.
- Dokumen ini tidak mengesahkan angka database operasional atau layout dokumen melalui review manual.

## Approved invariants and boundaries

Kontrak source: akses laporan melalui `ManagementReportRequest` dan gate
`view-management-reports`. Filter serta sumber data laporan dibangun di server.
Jangan menyamakan seluruh kartu operasional dengan metrik bulanan; sumber tanggal
(`created_at`, `received_at`, `order_date`) berbeda sesuai query masing-masing.
Pertahankan cakupan toko/alokasi ketika memodifikasi dashboard dan ekspor.
Output layar dan unduhan harus mengikuti definisi filter laporan yang sama.

## Evidence level and environment

Hasil gate ada pada [baseline verifikasi](../../development.md#baseline-verifikasi-2026-11-05).
Test relevan di `tests/Feature/`: `DashboardTest.php`,
`LocalDashboardSimulationTest.php`, `Central/ManagementReportTest.php`,
`Central/InventoryStockReportTest.php`, `Central/PurchaseOrderPrintTest.php`,
dan `Central/BankRequestTest.php`. Test unduhan tidak menggantikan inspeksi visual.

## Deployment and manual-QA status

QA browser pagination/filter/detail dicatat pada rekonsiliasi 2026-11-27.
Layout cetak/PDF/Excel secara visual belum diaudit ulang; deployment tidak dilakukan.
Seeder demo tidak dijalankan pada database aplikasi.

## Unresolved owner decisions

Belum ada bukti operator menyetujui definisi metrik, layout cetak dan hasil laporan
untuk deployment. Angka demo hanya berlaku pada fixture/periode yang sesuai.

## Immediate next action

QA operator workbook final di Microsoft Excel/printer yang dipakai pengguna;
periksa keterbacaan laporan 13 kolom. [Bukti lokal](../../excel-audit.md).

QA operator dokumen PDF final dengan data operasional dan printer pengguna;
verifikasi fixture/render lokal pada [hasil PDF](../../pdf-audit.md).

Ukur ulang Lighthouse pada build production lokal dengan sesi pusat berizin;
catat median tiga run dan simpan JSON/trace sebelum optimasi LCP berikutnya.

Periksa layout PDF/cetak rekap semua toko dan nama toko panjang melalui QA
operator; lanjutkan perbandingan kolom layar, PDF dan Excel untuk tipe lain.
