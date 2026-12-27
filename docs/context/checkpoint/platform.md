# Platform Checkpoint

## Ownership

Autentikasi Fortify, undangan pengguna, role/policy, keanggotaan toko, master
item/kategori/unit/supplier, halaman bersama, konfigurasi dan gate CI.
Entry point: `routes/web.php`, `routes/settings.php`, `bootstrap/app.php`,
`app/Providers/AppServiceProvider.php`, `app/Providers/FortifyServiceProvider.php`,
controller `Auth`, `Settings`, serta controller master data pada `Central`.
Tabel utama: users, store_user, stores, items, item_categories, units, suppliers.

## Implemented current-source capability

### Current working-tree reconciliation — 2026-12-23

- Halaman login (`resources/js/pages/auth/login.tsx`) disederhanakan menjadi
  layout terpusat elegan dengan latar `.welcome-ambient` yang sudah ada (menghormati
  `prefers-reduced-motion`), tanpa top bar, badge, strip gradien biru, ikon
  dekoratif email, maupun teks helper berulang. Kartu `bg-card/88` beraksen
  hairline emas `#C5A059` tipis memakai `nts-logo-gold.svg` + `TULOLA`, input/tombol
  `h-10`, label ringkas (`Email`, `Kata sandi`, `Ingat saya`, `Masuk`), placeholder
  `nama@contoh.com`, dan footer ringkas (`Beranda` + `PT. Napak Tilas Seni`).
- Opsi `PasskeyVerify` dihapus dari halaman login atas permintaan pemilik;
  `passkey-verify.tsx`, `confirm-password.tsx`, `settings/security.tsx`,
  `AuthLayout` serta konfigurasi backend passkeys tidak diubah. Kontrak form
  Fortify, `tabIndex`, `data-test="login-button"`, alert status/error
  (`role="status"` / `role="alert"`) dan `resetOnSuccess` tetap.
- Verifikasi: `bun run check` lulus, `bun run test:frontend` lulus (63 pass /
  245 expect), `php artisan test --filter=AuthenticationTest` lulus (6 passed /
  13 assertions), dan `bun run build` lulus (2379 modul / 11,74 detik).
  Render visual browser, mode gelap, dan pengujian interaksi passkey nyata belum
  dilakukan pada tugas ini.

### Current working-tree reconciliation — 2026-11-29

- Gate koreksi nama: composer ci:check exit 0; 217 feature / 2883 assertions dan
  63 frontend / 245 assertions lulus, TypeScript/Pint lulus, PHPStan 0 error.
  Build lulus (2379 modul / 7,10 detik). Pencarian branding, validator strict,
  tautan lokal dan git diff --check lulus; tidak ada email nyata dikirim.


- Koreksi nama dari pemilik: identitas dokumen PDF/Excel/CSV dan undangan email
  cukup Tulola/TULOLA; nama badan usaha tetap PT. Napak Tilas Seni. Placeholder
  email memakai contoh.com. Tidak ada alamat akun operasional yang diubah.

- DateRangePicker bersama menggantikan seluruh pasangan filter Dari/Sampai.
  Satu trigger membuka kalender rentang dengan pemilihan awal/akhir, urutan balik
  otomatis, rentang satu hari, navigasi bulan/keyboard, Hapus dan Pilih Rentang.
  Draft pilihan baru dikomit setelah Pilih Rentang; Escape/klik luar membatalkan.
  Hidden fields date_from/date_to tetap ISO, tampilan DD/MM/YYYY; disabled tidak
  mengirim payload. Popover dibatasi lebar/tinggi viewport dan dapat scroll.
- Gate date range: composer ci:check exit 0, 210 feature / 2751 assertions,
  63 frontend / 245 assertions lulus tanpa gagal/skip; TypeScript/Pint lulus,
  PHPStan 0 error. Bukti dan batas QA pada
  [filter date range](../../development.md#filter-date-range--2026-11-29).
- Gate final timeline: composer ci:check exit 0; 210 feature / 2751 assertions,
  59 frontend / 229 assertions lulus tanpa gagal/skip; TypeScript/Pint lulus,
  PHPStan 0 error. Build 2377 modul / 7.30 detik lulus. Checkpoint strict,
  62 tautan lokal dan git diff --check lulus.
- Komponen Timeline/TimelineCard bersama ditambahkan untuk riwayat operasional,
  memuat judul, dokumen, pelaku, waktu, catatan dan konten tambahan; semantic ol/li
  serta time/dateTime, wrap dokumen/catatan pada mobile dan empty state tanpa event
  rekaan. Dua regresi frontend melindungi metadata, urutan dan escaping catatan.
- Bukti pemeriksaan dan batas QA pada
  [timeline riwayat operasional](../../development.md#timeline-riwayat-operasional--2026-11-29).
- Bug menu aktif drawer diperbaiki: sidebar memakai pencocokan parent route
  dengan batas segmen, bukan URL persis. Detail/create/edit mempertahankan menu
  induk pusat/toko; query/hash/trailing slash dinormalisasi, prefix mirip ditolak.
  Grup otomatis terbuka saat pindah route aktif; tautan aktif memiliki aria-current.
- QA Chrome /central/orders/2 menandai Order Internal (data-active=true dan
  aria-current=page), /central/requests/18 menandai Permintaan (PR). Screenshot
  memperlihatkan highlight biru saat drawer order terbuka. Tidak memutasi data.
  Portal toko dicakup test path, belum dibuka ulang dengan sesi PIC.
- Gate final: composer ci:check lulus (207 feature / 2720 assertions, 57 frontend /
  219 assertions, tanpa gagal/skip; TypeScript/Pint/PHPStan 0 error). Build lulus
  2376 modul / 9.59 detik. Checkpoint strict dan diff whitespace lulus.
- Bukti final ada pada [menu aktif drawer](../../development.md#menu-aktif-drawer--2026-11-29).
- Modal konfirmasi global berada di `components/common/confirmation-modal.tsx`:
  primitive bersama, provider untuk post/delete sederhana, prompt untuk submit form.
  Fokus terperangkap, kembali/Escape/klik luar ditahan saat busy; tombol dinonaktifkan
  melalui fieldset. Desktop memakai panel tengah max-w-md; mobile menyisakan 16 px.
- Native confirm pengguna/lepas PIC diganti modal global; hapus item/kategori,
  akun dan passkey memakai primitive sama. Form pengelolaan/penugasan tetap drawer.
  Menonaktifkan 2FA kini meminta konfirmasi; tidak diuji pada akun nyata.
- Helper text petunjuk berulang dikurangi pada master, pengaturan dan auth;
  EmptyState.description menjadi opsional. Label, validasi, akses keamanan,
  status kosong, data stok dan konsekuensi tindakan tetap tersedia.
- Gate final modal global: composer ci:check exit 0; 207 feature / 2720 assertions,
  55 frontend / 206 assertions lulus tanpa gagal/skip; TypeScript/Pint lulus,
  PHPStan 0 error. Build 2375 modul / 7.59 detik lulus. Bukti dan batas QA pada
  [modal konfirmasi global](../../development.md#modal-konfirmasi-global--2026-11-29).
- Footer drawer bersama kini memisahkan kontrol pertama (Tutup) di kiri dan aksi
  dalam grup kanan; tombol panjang boleh membungkus baris di mobile. Batas Fragment
  React dipertahankan agar perubahan mode tidak memakai ulang tombol sebagai submit.
  Label penutup form master menjadi Tutup; handler, disabled dan form tetap.
  Empat regresi footer lulus; QA master barang/kategori/supplier/pengguna/toko pada
  mobile 320/375 px menunjukkan scrollWidth footer sama dengan clientWidth.
- Verifikasi footer global: composer ci:check exit 0, 207 feature / 2720 assertions,
  52 frontend / 199 assertions, tanpa gagal/skip; TypeScript/Pint lulus, PHPStan
  0 error. Build 2374 modul / 7.83 detik lulus. Bukti dan batas QA pada
  [footer drawer global](../../development.md#footer-drawer-global--2026-11-29).
- Audit lanjutan PR /central/requests/18: marker public/hot muncul kembali.
  Menghapus marker sekali tidak menjamin mode production bertahan. Config
  frontend.use_build (VITE_USE_BUILD, default false) kini mengarahkan Laravel
  ke hot path terpisah yang tidak ditulis Vite. Opsi lokal diaktifkan true;
  APP_ENV, debug, role, database dan proses situs lain tidak diubah.
- Dua test regresi / 7 assertions lulus: marker hot ditulis ulang tetap memakai
  manifest dan tanpa React refresh; default false tetap mendukung HMR.
  Fixture awal kurang src pada manifest, kemudian dilengkapi dan run lulus.
- Browser PR pusat berhasil dibuka pada tab audit terpisah. Script app/halaman
  dan CSS memakai /build/assets/, tanpa @vite/client. Loader Herd terpisah tetap
  disisipkan; parameter resmi loader herd=preview menghentikan mount widget.
  URL PR dengan ?herd=preview terverifikasi tanpa badge/widget. Ini hanya mode
  preview tooling lokal, bukan bypass otorisasi. Skor Lighthouse baru belum diukur.
- Verifikasi akhir: composer ci:check lulus (207 feature / 2720 assertions,
  48 frontend / 188 assertions, TypeScript/Pint/PHPStan 0 error). Build 2373 modul /
  10,06 detik lulus. HTTP login 200 tetap memakai build saat public/hot ada,
  tanpa Vite client/React refresh. Checkpoint strict dan diff whitespace lulus.
- Bukti dan pemulihan HMR ada pada
  [audit PR lanjutan](../../development.md#audit-lanjutan-lighthouse-pr--2026-11-29).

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

- Audit operasi UI 2026-11-28: pilihan Bank Permintaan pusat menyimpan record
  lengkap lintas halaman, sehingga jumlah, toko preview dan ID payload konsisten;
  perubahan filter membersihkan pilihan. Pembuatan PO memakai useForm, error tetap
  tampil dan drawer/isian hanya ditutup/reset setelah sukses, bukan onFinish.
  Penerimaan toko mempertahankan state pada error dan remount setelah sukses.
- Kartu total Bank Permintaan pusat dihitung dari seluruh query terfilter yang
  sama dengan tabel/ekspor. Test reproduksi awal menunjukkan total 2 saat tabel 1;
  suite BankRequestTest sesudah fix 14 passed / 219 assertions. Tidak ada perubahan
  aturan transaksi, otorisasi, schema atau dependensi.
- Unit frontend mencakup 12 tampilan operasional kosong, metadata ukuran halaman,
  pemilihan lintas halaman, guard tanggal, navigasi drawer serta form/read-only PR.
  Suite 44 passed / 176 assertions. Test kontrak cetak/Excel untuk sembilan tipe,
  Semua Toko/toko terpilih dan parameter pagination: suite laporan 14 passed /
  1138 assertions. Pemeriksaan ini bukan bukti seluruh interaksi browser PIC.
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

- Audit drawer global: detail PR yang dibuka dari Bank Permintaan sekarang
  mengenali URL bank pusat/toko sebagai asal yang sah dan kembali beserta query.
  Sebelumnya pencocokan hanya daftar PR sehingga konteks bank hilang. Test regresi
  awal gagal, lalu 2 test navigasi / 8 assertions lulus; asal lintas portal/URL luar
  tetap ditolak. Perubahan hanya pencocokan latar/tujuan tutup, tanpa rute baru.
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
- Klik baris daftar barang, supplier, toko dan pengguna membuka drawer detail
  memakai `DataTableRow` global. Tombol/tautan/checkbox/menu di dalam baris tidak
  memicu aksi baris; Enter/Spasi pada baris didukung dan pemilihan teks tidak membuka
  drawer. Detail/edit/create tetap drawer. Konfirmasi hapus barang serta preview
  foto sampel kini juga drawer, tidak lagi modal tengah.
- Bukti verifikasi klik baris, batas QA dan hasil build/CI dicatat di
  [panduan pengembangan](../../development.md#klik-baris-dan-drawer--2026-11-27).

- Penutupan refactor arsitektur: verifikasi ulang `composer ci:check` di luar
  sandbox lulus (194/194 feature test, 1702 assertions; 19/19 frontend test,
  76 assertions; TypeScript/Pint lulus, PHPStan 0 error). Percobaan sandbox
  berhenti pada akses konfigurasi PHPStan, tanpa perubahan konfigurasi.
  `bun run build` lulus, 2365 modul / 12.80 detik. Empat checkpoint strict,
  37 tautan lokal dan `git diff --check` lulus. QA browser tidak diulang.

- Drawer global pada `components/common/drawer.tsx` menyediakan header/footer tetap
  dan body scroll. Master barang, kategori/satuan, supplier, toko/PIC dan pengguna/
  penugasan memakai komponen ini. `record-fields.tsx` membuat detail dan edit
  memakai susunan field yang sama: detail berupa teks dan tidak merender form.
- QA Chrome: detail/edit/tambah barang, detail pengguna lalu mode akun manual,
  kategori, serta lebar ponsel 390 px diperiksa tanpa menyimpan data. Perbaikan
  transisi detail pengguna ke tambah akun manual diverifikasi kembali di browser.
- Bukti drawer terbaru: CI lulus (194 feature test / 1702 assertions; 19 frontend
  test / 76 assertions), PHPStan 0 error, Pint/TypeScript dan build lulus.
  Detail run, kegagalan sandbox dan batas QA ada pada
  [verifikasi drawer](../../development.md#drawer-global--2026-11-27).

- Refactor struktural form PR toko: halaman tetap pada entry Inertia yang sama;
  komponen `StockItemsCard`, `SpecialItemsCard` dan tipe berada di
  `resources/js/features/purchase-requests/`. State, guard `onBefore`, route,
  field multipart, format tanggal, batas stok dan breadcrumb dipertahankan.
- Indeks konteks diringkas dan peta modul ditambahkan. Riwayat dipindah ke
  [arsip rekonsiliasi](../history/platform-through-2026-11-06.md), tanpa menghapus
  bukti lama. Backend, schema, dependensi dan aturan bisnis tidak berubah.
- Selisih dari checkpoint lama: working tree awal sudah berisi perubahan
  layout/drawer dan halaman pusat. Perubahan tersebut dipertahankan sebagai
  pekerjaan pengguna, bukan hasil refactor ini.
- Verifikasi working tree gabungan tercatat pada bukti drawer di atas; regresi
  form PR yang diekstrak juga tercakup dalam 19 test frontend yang lulus.
- Refactor struktural tidak menjalankan migrasi/seeding atau commit/push; QA
  browser drawer pusat tercatat terpisah di atas.

### Operational capabilities

- Login, reset password, verifikasi email, two-factor dan passkeys dikonfigurasi melalui Fortify; pendaftaran publik tidak diaktifkan pada `config/fortify.php`.
- Undangan lewat token memiliki controller serta test `tests/Feature/Auth/InvitationTest.php`.
- Portal pusat/toko dilindungi `auth`, `verified`, `active`, dan middleware role. Policy/gate terdaftar pada `AppServiceProvider`.
- Pengelolaan pengguna, toko/keanggotaan, dan master data memiliki route dan feature test pada `tests/Feature/Central/`.
- Pipeline pengembangan memakai Bun; test, Pint, PHPStan dan TypeScript tersedia pada script Composer.
- Halaman welcome internal satu layar memberi akses login atau dashboard sesuai sesi, dengan layout responsif tanpa bagian promosi panjang.
- Input tanggal bersama menampilkan DD/MM/YYYY dengan payload ISO; input waktu penerimaan mempertahankan datetime lokal dengan tanggal dan jam terpisah.

## Intentionally unimplemented or unapproved behavior

- Tugas baseline ini tidak mengaktifkan registrasi publik, mengubah role, atau memperluas hak mutasi.
- Tidak ada perubahan schema/dependensi atau konfigurasi deployment yang disetujui melalui checkpoint ini.

## Approved invariants and boundaries

Bagian ini merekam kontrak source/test yang harus dipertahankan, bukan keputusan
produk baru: gate `access-central` berbeda dari gate pengelolaan per modul;
keanggotaan toko aktif membatasi akses PIC. `Gate::before` super admin tetap
mengembalikan pemeriksaan stateful PR/order kepada policy. Pertahankan pembatasan
tersebut dan test `Central/WorkflowStateAuthorizationTest.php`.

## Evidence level and environment

Source diperiksa pada Windows, PHP 8.5.12 dan Bun 1.4.4. Hasil seluruh gate dan
batasnya ada pada [baseline verifikasi](../../development.md#baseline-verifikasi-2026-11-05).
Test relevan: `Auth/`, `Settings/`, `Central/MasterDataManagementTest.php`,
`Central/StoreManagementTest.php`, `Central/StoreUserManagementTest.php`, dan
`Central/WorkflowStateAuthorizationTest.php` di bawah `tests/Feature/`.

## Deployment and manual-QA status

QA browser komponen tabel/pagination dicatat pada rekonsiliasi 2026-11-27.
Deployment tidak dilakukan; tidak ada migrasi atau seeding database aplikasi.

## Unresolved owner decisions

Belum ada bukti persetujuan operator/owner atas baseline ini atau target
deployment yang akan menjadi acuan penerimaan. Jangan menyimpulkan kesiapan produksi.

## Immediate next action

Ukur ulang Lighthouse pada build production lokal dengan sesi pusat berizin;
catat median tiga run dan simpan JSON/trace sebelum optimasi LCP berikutnya.

Lakukan QA operator drawer dengan sesi PIC toko: create/edit PR, validasi,
upload multipart, refresh/Back serta penerimaan; sertakan skenario reservasi dua
toko pada MySQL tanpa reset atau koreksi data otomatis.
