# Purchasing Checkpoint

## Ownership

PR toko, persetujuan/penolakan pusat, bank permintaan, draft dan penempatan order
internal, alokasi item lintas PR, penerimaan toko, dan notifikasi proses.
Source: `app/Actions/Requests/`, `app/Actions/Orders/`, `app/Actions/Receipts/`,
policy PR/order/receipt, controller pusat/toko, dan `PurchasingNotificationService`.
Tabel: purchase_requests, purchase_request_items, purchase_request_status_histories,
purchase_orders, purchase_order_items, purchase_order_request_items, receipts,
receipt_items, activity_logs. UI: requests, bank-requests, orders dan incoming.

## Implemented current-source capability

### Current working-tree reconciliation — 2026-12-23

- Portal store menyebut nilai `central_stock` sebagai `Tersedia untuk Diajukan`.
  Nilai tetap dihitung server melalui `CentralStockAvailability`, sementara detail
  reservasi PR/PO tidak dibuka di portal store. Pesan placeholder, toast, dan
  validasi submit diselaraskan dengan istilah availability.
- Verifikasi `bun run check`, test frontend form (21 passed), `git diff --check`,
  dan `bunx vite build` lulus.

### Current working-tree reconciliation — 2026-12-23

- Review PR pusat (`/central/requests/{id}`) kini mengganti kolom `Info Stok Toko`
  dengan `Stok Pusat` (stok fisik pusat realtime dari `store_stocks` lewat
  `stockChecks[].physical`), sementara `stockChecks[].available` tetap menjaga
  banner dan guard approval kekurangan stok.
- Form PR toko (`/store/requests/create` & edit) kini mempratinjau pengurangan
  `Tersedia` secara langsung saat pengguna memilih barang/mengisi jumlah sebelum
  submit, termasuk mencegah duplikasi baris item melebihi stok tersedia di sisi UI.
- Aturan transaksi tidak diubah: reservasi sejak `SUBMITTED`, pembebasan saat
  ditolak, dan pengurangan stok fisik pusat tetap saat konfirmasi penerimaan
  (`ConfirmReceipt`).
- Verifikasi: `PurchaseRequestProcessingTest` + `StockReservationTest` 25 passed /
  273 assertions, Pint passed, `request-form.test.tsx` 21 passed / 97 expect() calls,
  `bun run types:check` exit 0.

### Current working-tree reconciliation — 2026-11-29

- Gate Excel final: `composer ci:check` exit 0; 217 feature / 2883 assertions,
  63 frontend / 245 assertions lulus tanpa gagal/skip; TypeScript/Pint lulus,
  PHPStan 0 error. `bun run build` exit 0: 2379 modul / 7,29 detik.
- Tiga checkpoint strict, tautan lokal, whitespace dan review diff lulus.
- Empat belas fixture XLSX dirender dan XML cetaknya diperiksa; nama panjang,
  nol baris, valuasi dan kontrak filter tercakup. [Bukti Excel](../../excel-audit.md).

- Excel Bank Permintaan memakai ExcelDocument bersama, mempertahankan filter/scope dan kuantitas sumber. Teks spesifikasi/alasan dibungkus dengan tinggi baris adaptif; header/footer/cetak sama dengan laporan/inventory. CSV tidak diubah. Lihat [hasil Excel](../../excel-audit.md).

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

- PDF order memakai header/footer bersama, seluruh toko/PR alokasi dicantumkan dengan fallback PR langsung untuk data lama. Halaman kosong dan klaim Maks. 2 Lembar dihapus; portrait tetap. Lihat [hasil PDF](../../pdf-audit.md).

- Filter PR/order/bank pusat dan PR/bank/penerimaan toko memakai satu DateRangePicker.
  Kontrak parameter ISO dan query pagination/ekspor tetap. QA PR pusat memilih
  20 lalu 5 November menjadi 5–20 November dan URL ISO benar. Mobile 320 px kalender
  muat (295 px, x=12); halaman toko dicakup source/test render, belum QA PIC ulang.
- Gate date range: composer ci:check exit 0, 210 feature / 2751 assertions,
  63 frontend / 245 assertions lulus tanpa gagal/skip; TypeScript/Pint lulus,
  PHPStan 0 error. Bukti dan batas QA pada
  [filter date range](../../development.md#filter-date-range--2026-11-29).
- Gate final timeline: composer ci:check exit 0; 210 feature / 2751 assertions,
  59 frontend / 229 assertions lulus tanpa gagal/skip; TypeScript/Pint lulus,
  PHPStan 0 error. Build 2377 modul / 7.30 detik lulus. Checkpoint strict,
  62 tautan lokal dan git diff --check lulus.
- Riwayat operasional memakai Timeline/TimelineCard bersama. Detail PR dan order
  pusat/toko kini memuat perjalanan dari histori PR, draft order, audit status/update
  order, dan receipt terkonfirmasi sampai parsial/selesai/batal sesuai catatan nyata.
  Sumber `PurchasingTimeline` memakai relasi langsung dan alokasi (multi-PR/order),
  tanpa migrasi atau event/timestamp rekaan. Waktu dikirim ISO timezone; detik sama
  diurutkan menurut tahap workflow dan ID stabil. Receipt memuat total diterima.
- Scope portal toko membatasi histori PR/receipt ke toko terpilih; nama pelaku
  transisi penerimaan global order disembunyikan untuk menghindari kebocoran PIC
  toko lain. PR detail hanya membawa histori PR itu sendiri dan order terkait.
- Riwayat tanda terima detail dan dashboard toko menjadi timeline. Riwayat PR pada
  drawer toko memakai garis/titik timeline, tetap mempertahankan tautan dan status.
- QA Chrome order #12 memperlihatkan PR draft/diajukan/disetujui lalu draft order;
  mobile 375 px timeline 4 event dengan scrollWidth=clientWidth 261 px. Tidak ada
  transaksi aplikasi dijalankan pada tugas timeline. Selesai/parsial dan scope toko
  dibuktikan lewat feature test; browser PIC/receipt selesai belum diuji ulang.
- Bukti pemeriksaan dan batas QA pada
  [timeline riwayat operasional](../../development.md#timeline-riwayat-operasional--2026-11-29).
- Konfirmasi kirim/batal order dan penolakan PR kini modal tengah global, bukan
  drawer. Persetujuan PR, Ajukan PR (daftar/detail/create/edit), dan konfirmasi
  penerimaan memakai prompt global; draft/edit/detail tetap drawer. Enter/submit
  form approval/penerimaan/pengajuan tidak melewati tahap konfirmasi.
- QA Chrome PR demo #3: Review hanya mengaktifkan mode review, Setujui membuka
  modal; Kembali mempertahankan Diajukan. Uji konfirmasi akhir yang diizinkan
  memproses 2 pcs dan membuat draft order #12 (ORD/2026/11/0011); busy terlihat,
  modal menutup setelah sukses dan Lihat Order membuka #12. Kirim dibuka/ditutup,
  tanpa mengirim order. Penolakan kosong ditahan validasi browser.
- Pengguna menyatakan data lokal boleh diproses dan tidak meminta pemulihan
  PR demo #2/order #11 dari insiden terdahulu. Batas larangan uji Review lama
  dicabut oleh izin ini; verifikasi ulang Review sudah berhasil.
- Gate final modal global: composer ci:check exit 0; 207 feature / 2720 assertions,
  55 frontend / 206 assertions lulus tanpa gagal/skip; TypeScript/Pint lulus,
  PHPStan 0 error. Build 2375 modul / 7.59 detik lulus. Bukti dan batas QA pada
  [modal konfirmasi global](../../development.md#modal-konfirmasi-global--2026-11-29).
- Pola footer bersama diterapkan ke PR/order/bank/penerimaan: Tutup di kiri,
  aksi kanan, label PR diringkas menjadi Review/Tolak/Setujui dan Ajukan. Dokumen
  order memakai komponen DocumentActions bersama laporan; hak akses/status tetap.
- Insiden QA implementasi awal: flatten Fragment footer membuat tombol Review
  dipakai ulang sebagai submit; klik Review PR demo #2 memproses PR dan menghasilkan
  draft order #11. Source diperbaiki dengan mempertahankan batas Fragment dan test
  regresi identitas elemen. Data aplikasi tidak dipulihkan tanpa arahan pemilik.
  Uji ulang klik Review ditolak auto-review karena risiko transaksi; tidak diulang.
  QA browser portal toko/penerimaan dan Review setelah fix masih belum terbukti.
- Verifikasi footer global: composer ci:check exit 0, 207 feature / 2720 assertions,
  52 frontend / 199 assertions, tanpa gagal/skip; TypeScript/Pint lulus, PHPStan
  0 error. Build 2374 modul / 7.83 detik lulus. Bukti dan batas QA pada
  [footer drawer global](../../development.md#footer-drawer-global--2026-11-29).
- Drawer order pusat diringkas: Tutup di kiri; Edit, Batalkan, Kirim di kanan.
  Cetak Lembar Order/Unduh PDF dipindah ke dropdown Dokumen di atas body.
  Mode edit tetap Batal Edit/Simpan Perubahan; policy dan konfirmasi tidak berubah.
  PageDrawer menerima footerClassName opsional; hanya order memakai susunan ini.
- QA Chrome order #10: desktop, mobile 375x812 dan 320x740 lulus; empat tombol
  footer muat satu baris pada 320 px (scrollWidth = clientWidth 319 px).
  Dropdown terbuka melalui ArrowDown dengan fokus ke Cetak, serta Escape kembali.
  Edit/Batal Edit dan konfirmasi kirim/batal diperiksa tanpa menyimpan transaksi.
- Gate drawer order: composer ci:check exit 0 (207 feature test / 2720 assertions,
  48 frontend test / 188 assertions, tanpa gagal/skip), TypeScript/Pint lulus,
  PHPStan 0 error; build lulus (2373 modul / 11.39 detik). Lihat
  [bukti footer order](../../development.md#footer-drawer-order--2026-11-29).
- Gate final drawer PR: composer ci:check exit 0, 207 feature test / 2720
  assertions dan 48 frontend test / 188 assertions lulus tanpa gagal/skip;
  TypeScript/Pint lulus, PHPStan 0 error. Build lulus (2373 modul / 11.08 detik).
  Checkpoint purchasing/inventory strict, 34 tautan lokal dan git diff --check lulus.
- Drawer PR pusat: riwayat kini timeline kronologis (created_at lalu id), dengan
  aktor, catatan dan waktu. Footer menyediakan Lihat Order untuk semua order
  terkait lewat relasi langsung maupun alokasi, tanpa duplikat dan mengikuti policy.
- Keputusan pengguna 2026-11-29: bila satu barang reguler kekurangan stok pusat
  dibanding total jumlah diminta, seluruh PR belum boleh disetujui, termasuk saat
  reviewer mengurangi jumlah kirim. UI menampilkan tersedia/diminta/kekurangan,
  menonaktifkan submit dan memblokir onBefore; server memeriksa ulang dalam
  transaksi dengan locking. Cadangan PR sendiri dikecualikan; cadangan lain tetap
  dihormati. Kantor pusat/saldo yang hilang dianggap stok nol. Item khusus tetap
  mengikuti keputusan kirim/bank yang sudah ada.
- QA Chrome: timeline PR #18 terlihat; mode review dibuka lalu dibatalkan tanpa
  submit. PR #17 menampilkan Lihat Order dan membuka drawer order #9. Browser
  dikembalikan ke #18. Skenario stok kurang tidak dibuat di database aplikasi;
  validasi/rollback diperiksa melalui feature test SQLite in-memory.
- Bukti final tugas ini dicatat pada [verifikasi drawer PR](../../development.md#drawer-pr-timeline-stok-dan-order--2026-11-29).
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
### Current working-tree reconciliation — 2026-11-27

- Audit drawer global: detail PR yang dibuka dari Bank Permintaan sekarang
  mengenali URL bank pusat/toko sebagai asal yang sah dan kembali beserta query.
  Sebelumnya pencocokan hanya daftar PR sehingga konteks bank hilang. Test regresi
  awal gagal, lalu 2 test navigasi / 8 assertions lulus; asal lintas portal/URL luar
  tetap ditolak. Perubahan hanya pencocokan latar/tujuan tutup, tanpa rute baru.
- Klik baris daftar PR pusat/toko, order pusat, penerimaan toko dan Bank Permintaan
  membuka drawer detail dokumen terkait. Bank memakai detail PR asal; drawer yang
  dibuka tetap mengikuti otorisasi server. Panel penolakan PR, kirim dan batal order
  diseragamkan menjadi drawer. Route URL tetap ada untuk tautan langsung tetapi
  tampilan create/edit/detail seluruh transaksi tersebut selalu drawer.
- Bukti verifikasi klik baris, batas QA dan hasil build/CI dicatat di
  [panduan pengembangan](../../development.md#klik-baris-dan-drawer--2026-11-27).

- Penutupan refactor arsitektur: verifikasi ulang `composer ci:check` di luar
  sandbox lulus (194/194 feature test, 1702 assertions; 19/19 frontend test,
  76 assertions; TypeScript/Pint lulus, PHPStan 0 error). Percobaan sandbox
  berhenti pada akses konfigurasi PHPStan, tanpa perubahan konfigurasi.
  `bun run build` lulus, 2365 modul / 12.80 detik. Empat checkpoint strict,
  37 tautan lokal dan `git diff --check` lulus. QA browser tidak diulang.

- PR create/edit/detail toko memakai field PR bersama; mode detail mempertahankan
  jumlah historis dan tidak memakai batas stok terkini untuk menampilkan jumlah.
  Detail PR pusat, order pusat dan penerimaan toko kini berupa drawer route.
  PR pusat awalnya hanya-baca; aksi Review Permintaan mengaktifkan form keputusan
  pada susunan item yang sama, dan Batal Review mereset state form.
  Catatan/target order diedit dalam drawer yang sama; konfirmasi penerimaan dibuka
  lewat aksi footer. Form pembuatan order Bank Permintaan juga memakai drawer.
- `DrawerPageHost` menyimpan daftar yang dikunjungi sebagai latar selama navigasi
  satu modul; tutup kembali ke URL daftar beserta query. URL langsung/refresh tetap
  dapat membuka drawer dengan tujuan tutup ke daftar. Latar daftar hanya tersedia
  bila sebelumnya dikunjungi, tidak diambil ulang untuk tautan langsung.
- QA Chrome pusat membuktikan detail/review PR, order tanpa input saat detail,
  edit order dalam satu drawer dan asosiasi tombol footer dengan form, serta query
  status tetap sesudah ditutup. Tidak submit/approve/place/receive data aplikasi.
  Portal toko menolak sesi pusat (403); alur PIC belum diuji browser. Regresi render
  PR dan payload multipart lulus; seluruh CI 194 feature / 19 frontend test lulus.
  [Bukti dan batas QA](../../development.md#drawer-global--2026-11-27).

- Refactor struktural form PR toko: halaman tetap pada entry Inertia yang sama;
  komponen `StockItemsCard`, `SpecialItemsCard` dan tipe berada di
  `resources/js/features/purchase-requests/`. State, guard `onBefore`, route,
  field multipart, format tanggal, batas stok dan breadcrumb dipertahankan.
- Indeks konteks diringkas dan peta modul ditambahkan. Riwayat dipindah ke
  [arsip rekonsiliasi](../history/purchasing-through-2026-11-06.md), tanpa menghapus
  bukti lama. Backend, schema, dependensi dan aturan bisnis tidak berubah.
- Selisih dari checkpoint lama: working tree awal sudah berisi perubahan
  layout/drawer dan halaman pusat. Perubahan tersebut dipertahankan sebagai
  pekerjaan pengguna, bukan hasil refactor ini.
- Verifikasi working tree gabungan tercatat pada bukti drawer di atas; regresi
  form PR yang diekstrak juga tercakup dalam 19 test frontend yang lulus.
- Refactor struktural tidak menjalankan migrasi/seeding atau commit/push; QA
  browser drawer pusat tercatat terpisah di atas.

### Operational capabilities

- Draft PR dapat disimpan/diajukan. `ProcessPurchaseRequest` meninjau item, mencatat kuantitas disetujui/bank, menyelesaikan PR ke `PROCESSED` dan membuat draft order untuk item disetujui.
- Draft belum mencadangkan stok. Submit item `STOCK` langsung mencadangkan jumlah diminta: stok 2 yang diminta 2 oleh toko A menyisakan 0 untuk pengajuan berikutnya, termasuk sebelum approval. Item `SPECIAL` tidak mencadangkan stok.
- Approval mengecualikan cadangan PR sendiri lalu memindahkannya ke alokasi order secara atomik. Jumlah tidak disetujui, penolakan PR dan pembatalan draft order membebaskan cadangan terkait.
- Item `SPECIAL` dapat masuk Bank Permintaan. `CreateOrderFromBankRequests` mengelompokkan pilihan per toko dan menghasilkan draft order dengan alokasi ke item PR.
- `PlacePurchaseOrder` mengubah draft menjadi `ORDERED`; `CancelPurchaseOrder` hanya membatalkan draft.
- `ConfirmReceipt` menerima sebagian/lengkap berdasarkan outstanding tiap alokasi, memvalidasi toko penerima, dan menyinkronkan status order.
- Notifikasi undangan/pengajuan/order/penerimaan memakai mail service. Error SMTP dicatat dalam log dan bukan jaminan delivery.

## Intentionally unimplemented or unapproved behavior

- Baseline ini tidak memperkenalkan pembatalan order setelah ditempatkan, reopening PR, atau perubahan kuantitas pecahan.
- `PurchaseRequestStatus::CANCELLED` ada pada enum; itu tidak membuktikan adanya endpoint pembatalan PR untuk pengguna pada route saat ini.
- Perubahan integrasi supplier/pembayaran atau alur penerimaan baru memerlukan tugas dan keputusan tersendiri.

## Approved invariants and boundaries

Kontrak source/test yang dipertahankan:

- PR `DRAFT` dapat diajukan, `SUBMITTED` dapat disetujui/ditolak; `PROCESSED` adalah persetujuan akhir PR, terpisah dari selesainya order.
- Jumlah disetujui dan bank tidak boleh negatif; totalnya tidak melebihi jumlah diminta dalam `ProcessPurchaseRequest`. Semua item harus ditinjau.
- Otorisasi mutasi order membatasi update/place/cancel ke `DRAFT`, walaupun enum transisi umum mencantumkan state lain. Jangan memakai enum untuk melewati policy/action.
- Membuat order dari Bank Permintaan mengikuti policy pembuatan order: super admin, admin pusat dan purchasing. Akses baca portal pusat saja tidak cukup.
- Alokasi menentukan toko dan batas penerimaan. Kuantitas penerimaan positif dan tidak melebihi outstanding yang belum diterima.
- Mutasi kritis berada dalam transaksi dengan locking. Persetujuan/penempatan order tidak mengurangi stok; dampak stok ada saat konfirmasi penerimaan.
- Saldo fisik terpisah dari stok tersedia untuk permintaan. Cadangan tetap terhitung sepanjang pengajuan sampai outstanding order diterima; penerimaan mengurangi saldo fisik dan outstanding tanpa menghitung cadangan dua kali. Approval tidak boleh memakai cadangan PR/order lain; penerimaan ditolak jika stok fisik pusat kurang.
- Jangan menganggap satu PR hanya punya satu order atau semua order hanya milik satu PR. Pertahankan relasi alokasi.

## Evidence level and environment

Source diperiksa pada baseline 2026-11-05; hasil perintah terpusat pada
[baseline verifikasi](../../development.md#baseline-verifikasi-2026-11-05).
Test utama: `InternalPurchasingWorkflowTest.php`,
`Central/PurchaseRequestProcessingTest.php`, `Central/BankRequestTest.php`,
`Central/WorkflowStateAuthorizationTest.php`, `Store/IncomingOrderReceivingTest.php`,
`Store/PurchaseRequestManagementTest.php`, dan `PurchasingNotificationServiceTest.php`
di bawah `tests/Feature/`. Test otomatis bukan bukti email terkirim nyata.

`StockReservationTest.php` awal: 5 regresi HTTP mencakup dua toko berebut stok, tiga
jalur submit, stok formulir, penolakan/restock, approval parsial, pembatalan order,
approval super admin saat stok kurang, penerimaan parsial dan rollback. Regresi
awal: 3 gagal/2 lulus sebelum perbaikan. CI implementasi awal: 185 passed, 0 skipped/failed,
1594 assertions; PHPStan 0 error, Pint/TypeScript/build lulus. Uji concurrency
MySQL dan QA browser belum dilakukan.

## Deployment and manual-QA status

Deploy, database deployment, SMTP nyata dan penerimaan operator belum diverifikasi.
Tugas dokumentasi ini tidak menjalankan transaksi pada database aplikasi.

## Unresolved owner decisions

Reservasi sejak pengajuan sudah diminta pengguna dan diimplementasikan; tidak ada
keputusan reservasi yang masih ditunggu. Kesiapan operasional tetap memerlukan QA.

## Immediate next action

QA operator dokumen PDF final dengan data operasional dan printer pengguna;
verifikasi fixture/render lokal pada [hasil PDF](../../pdf-audit.md).

Lakukan QA PIC timeline perjalanan PR/order konsolidasi sampai penerimaan parsial
dan lengkap, sambil memastikan scope histori toko lain tidak muncul.

Lanjutkan QA portal PIC untuk Ajukan PR multipart dan penerimaan dengan modal
konfirmasi, termasuk respons server gagal dan tampilan mobile pendek.

Verifikasi visual state stok kurang pada data QA terkontrol; lanjutkan QA operator
drawer dengan sesi PIC toko: create/edit PR, validasi,
upload multipart, refresh/Back serta penerimaan; sertakan skenario reservasi dua
toko pada MySQL tanpa reset atau koreksi data otomatis.
