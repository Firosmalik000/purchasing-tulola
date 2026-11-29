# Indeks dokumentasi Purchasing Tulola

Rekonsiliasi terakhir: 2026-11-29 (Asia/Jakarta).

## Current working-tree reconciliation — 2026-11-29

- Pemilik menetapkan nama tampilan cukup Tulola/TULOLA pada dokumen dan email.
  Identitas badan usaha tetap PT. Napak Tilas Seni.

- Excel laporan/inventory/bank memakai format bersama; valuasi, total kosong,
  metadata/filter, header/footer dan cetak diselaraskan.
  [Implementasi dan bukti Excel](../excel-audit.md).

- Seluruh Blade PDF/cetak berada di `resources/views/pdf/`, termasuk header/footer
  bersama; PDF dirender melalui `PdfDocument`.
- PDF/cetak memakai header/footer bersama; deskripsi pengantar dihapus. Enam temuan
  sinkronisasi/layout ditangani dan render kosong/panjang diperiksa.
  [Implementasi dan bukti](../pdf-audit.md).

- Seluruh filter tanggal berpasangan memakai satu DateRangePicker bersama,
  parameter date_from/date_to ISO tetap. QA PR/laporan dan ekspor terverifikasi;
  [bukti date range](../development.md#filter-date-range--2026-11-29).
- Riwayat operasional diseragamkan menjadi timeline; detail PR/order terhubung dari
  pengajuan sampai receipt/selesai berdasarkan catatan nyata. Scope toko tetap
  terisolasi. Tab mutasi stok mempertahankan filter, pagination dan drawer detail.
  [Bukti timeline](../development.md#timeline-riwayat-operasional--2026-11-29).
- Konfirmasi global kini memakai modal tengah; drawer untuk detail/create/edit.
  Helper text berulang dikurangi dengan tetap menjaga label, validasi dan data penting.
  QA Review/persetujuan lokal berhasil: PR demo #3 menghasilkan draft order #12
  hanya setelah konfirmasi. Pemilik mengizinkan data lokal diproses. Lihat
  [bukti modal](../development.md#modal-konfirmasi-global--2026-11-29).
- Footer drawer global diseragamkan: Tutup kiri, aksi kanan dan menu Dokumen untuk
  order/laporan. Gate 207 backend + 52 frontend lulus. Insiden QA PR demo #2 yang
  menghasilkan draft order #11 dicatat pada [checkpoint purchasing](checkpoint/purchasing.md);
  data belum dipulihkan. [Bukti/batas QA](../development.md#footer-drawer-global--2026-11-29).
- Drawer PR pusat memakai timeline dan tautan order terkait. Kekurangan satu barang
  reguler terhadap jumlah diminta memblokir seluruh approval di UI dan server;
  cadangan sendiri dikecualikan. Lihat [checkpoint purchasing](checkpoint/purchasing.md)
  dan [bukti verifikasi](../development.md#drawer-pr-timeline-stok-dan-order--2026-11-29).
- Audit performa lanjutan menemukan marker Vite development muncul kembali.
  VITE_USE_BUILD=true kini mempertahankan aset production lokal meskipun Vite hidup; font tak terpakai dihapus, cakupan Tailwind dibatasi, kontras
  primary tema gelap diperbaiki dan meta description ditambahkan. Pengukuran skor
  baru belum diukur. PR pusat kini bisa dibuka; ?herd=preview mematikan widget
  development Herd untuk pengukuran aplikasi. Lihat
  [bukti audit](../development.md#audit-lighthouse-laporan--2026-11-29).

## Current working-tree reconciliation — 2026-11-29

- Temuan drawer, pagination, filter/rekap/ekspor serta state validasi diperbaiki.
  Bukti dan batas per menu ada di [matriks audit UI](../ui-audit.md).
  QA browser PIC dengan penugasan aktif dan PDF visual masih pending.

## Current working-tree reconciliation — 2026-11-27

- Laporan memakai katalog kartu penuh halaman; data, filter dan aksi ekspor dibuka
  dalam satu drawer compact; filter inline dan aksi ekspor langsung di toolbar.
  Helper text laporan dibersihkan; label/error/snapshot dipertahankan.
- Rekap Distribusi Purchasing default Semua Toko; toko terpilih mengubah cakupan,
  alokasi dan metadata dokumen. Header pemohon diganti ringkasan rekap; PDF/cetak
  memakai context yang sama. [Bukti](../development.md#rekap-cakupan-toko--2026-11-27).
- Baris datatable master, purchasing, inventory dan laporan dapat dibuka ke drawer
  melalui klik/Enter/Spasi. Kontrol di dalam baris tetap terpisah. Inventory memakai
  edit stok yang tersedia; stok toko membuka create PR. Semua UI detail/create/edit
  tetap drawer, termasuk preview sampel. Lihat
  [bukti klik baris](../development.md#klik-baris-dan-drawer--2026-11-27).
- Drawer global diterapkan lintas master data, inventory dan purchasing. Detail/edit
  berbagi field, sedangkan header/footer tetap dan body dapat di-scroll. CI dan build
  lulus; QA browser pusat terarah selesai tanpa menyimpan transaksi. QA PIC belum
  dilakukan. Lihat [bukti drawer](../development.md#drawer-global--2026-11-27).
- Struktur tetap Laravel + Inertia. Backend memakai route/middleware, Form Request,
  policy, controller, action/service dan Eloquent; tidak ada layer repository baru.
- Form PR toko dipisah menjadi halaman orkestrasi dan komponen fitur stok/khusus
  di `resources/js/features/purchase-requests/`. Kontrak props dan payload tetap.
- Perubahan lokal layout/drawer serta halaman pusat sudah ada sebelum tugas ini;
  dipertahankan dan tidak diklaim sebagai hasil refactor.
- Hasil verifikasi terbaru ada pada checkpoint platform/purchasing. Riwayat
  pemeriksaan lama bukan bukti pengujian working tree terbaru.

## Mulai dari konteks minimum

1. Baca checkpoint pemilik modul pada tabel berikut.
2. Gunakan [peta modul](module-map.md) untuk memilih source dan test yang relevan.
3. Baca [arsitektur](../architecture.md) untuk batas lintas layer, atau
   [panduan pengembangan](../development.md) untuk perintah pemeriksaan.
4. Baca arsip hanya bila membutuhkan alasan atau bukti historis.

## Checkpoint Registry

| Modul | Checkpoint | Kepemilikan | Status |
| --- | --- | --- | --- |
| Platform | [platform.md](checkpoint/platform.md) | Autentikasi, role, master data, pengguna/toko, tooling dan CI | Baseline source tercatat |
| Purchasing | [purchasing.md](checkpoint/purchasing.md) | PR, bank permintaan, order internal, alokasi dan penerimaan | Baseline source tercatat |
| Inventory | [inventory.md](checkpoint/inventory.md) | Stok, valuasi, standar, batch dan ledger mutasi | Baseline source tercatat |
| Reporting | [reporting.md](checkpoint/reporting.md) | Dashboard, laporan manajemen dan ekspor | Baseline source tercatat |

## Aturan lintas modul

- Kuantitas dan uang berupa integer. Otorisasi dan batas status tetap di server,
  termasuk super admin. Pertahankan transaksi, row lock dan audit stok.
- Draft PR belum mencadangkan stok; submit mulai mencadangkan. Approval memeriksa
  stok bebas di luar cadangan sendiri; receipt ditolak bila stok fisik kurang.
- Migrasi/seeding database aplikasi memerlukan otorisasi. Test menggunakan SQLite
  in-memory; hasilnya tidak membuktikan concurrency MySQL atau deployment.
- Deployment, email nyata, QA operator menyeluruh dan concurrency belum dibuktikan.

## Riwayat dan panduan

- [Indeks historis sampai 2026-11-06](history/context-through-2026-11-06.md)
- [Setup dan simulasi lokal](../../README.md)
- [Aturan agent](../../AGENTS.md)

## Handoff & Branch Context

Checkpoint mencatat source, invariant dan bukti; bukan persetujuan produk baru.
Periksa status Git sebelum bekerja dan pertahankan perubahan pengguna.
