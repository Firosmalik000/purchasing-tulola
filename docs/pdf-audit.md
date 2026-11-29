# Audit template PDF — 2026-11-29

Status perbaikan: enam temuan audit di bawah sudah ditangani pada working tree.
Template laporan manajemen (sembilan jenis), inventory dan order sekarang mewarisi
`resources/views/pdf/layout.blade.php`, header/footer/context bersama.
`PdfDocument` menyatukan Dompdf, media cetak, A4, font dan nomor halaman X/Y.

## Perilaku setelah perbaikan

- Header yang sama: logo NTS, TULOLA/PT. NAPAK TILAS SENI, judul,
  waktu cetak DD/MM/YYYY HH:mm WIB dan pencetak. Referensi periode/nomor order/
  kode lokasi tetap tersedia pada header setiap halaman.
- Footer identitas dokumen dan nomor halaman konsisten di setiap halaman PDF.
  Margin, tipografi, tabel, area tanda tangan dan jarak disatukan; order tetap
  portrait, laporan/inventory landscape. Tidak ada batas dua lembar rekaan.
- Deskripsi pengantar/subtitle tidak ditampilkan. Periode, filter, rincian barang,
  nilai uang integer dan catatan pengiriman tetap tersedia sebagai data dokumen.
- KPI inventory dihitung setelah filter, pencarian memakai SKU/nama seperti layar,
  konteks kategori/status dicantumkan, dan standar toko nol dihormati seperti filter
  layar. PDF inventory kini juga mencantumkan kolom Standar Toko dari payload.
- Identitas order mengambil seluruh toko/PR unik dari alokasi, dengan fallback PR
  langsung untuk order lama tanpa alokasi. Total order/penerimaan tetap berasal
  dari data item/receipt yang sama. Order pendek tidak lagi mempunyai halaman kosong.

## Riwayat temuan sebelum perbaikan

Bagian berikut merekam kondisi awal audit, bukan status implementasi saat ini.

## Sinkronisasi data

1. **P2 — Ringkasan status inventory tidak mengikuti filter status.**
   `InventoryStockReportService.php:103–124` menambah penghitung sebelum
   `:127–140` melewati baris yang tidak cocok. Fixture stok 10/standar 20 dengan
   filter `habis` menghasilkan tabel kosong, total SKU 0, tetapi KPI Di Bawah
   Standar 1 SKU. Terbukti pada render PDF. Pindahkan agregasi status sesudah filter
   agar ringkasan dan tabel memakai dataset sama.
2. **P2 — Header order konsolidasi kehilangan toko dan sumber PR.**
   `PurchaseOrderController.php:166–176` mengambil toko alokasi pertama;
   `:225` hanya membaca PR langsung. Fixture 1 PO/3 PR dari PP dan PIM mencetak
   tujuan PP saja dan nomor PR `—`, sementara rekap laporan benar menunjukkan
   2 toko, 1 PO/3 PR dan distribusi PP 2/PIM 4. Susun seluruh identitas sumber
   dari alokasi, dengan fallback relasi langsung untuk data lama.
3. **P2 — Pencarian inventory layar dan PDF memiliki cakupan berbeda.**
   Source `InventoryController.php:176` mencari SKU/nama; service ekspor `:59–64`
   juga mencari nama kategori. Kata pencarian yang hanya cocok kategori dapat
   menghasilkan PDF berisi barang yang tidak muncul di layar. Temuan source;
   skenario ini belum direproduksi lewat HTTP pada audit ini.
4. **P2 — Metadata filter inventory tidak lengkap.**
   Controller menerapkan `category_id` dan `status`, tetapi payload service hanya
   membawa `search_query` dan header template hanya menampilkan pencarian.
   PDF tidak menjelaskan kategori/status aktif, terutama membingungkan saat kosong.

Laporan manajemen memakai `BuildManagementReport` yang sama untuk layar,
cetak, PDF dan Excel. Kolom/baris/konteks/ringkasan PDF langsung mengambil
payload tersebut. Kontrak filter/alokasi didukung suite laporan yang lulus;
ini tidak membuktikan kebenaran seluruh angka database operasional.

## Konsistensi header dan footer

5. **P2 — PDF order pendek mempunyai halaman kedua kosong.**
   Sampel route PDF dengan dua item menghasilkan 2 halaman; halaman kedua kosong
   menurut inspeksi PNG dan ekstraksi teks. `.sheet-container` memiliki
   `min-height: 297mm`, padding dan margin di dalam halaman yang juga bermargin.
   Reset pada `@media print` belum membuat hasil Dompdf bebas halaman kosong.
   Isolasi aturan layout PDF dan uji ulang pagination setelah perbaikan.
6. **P2 — Identitas dokumen/halaman lanjutan belum konsisten.**
   Template manajemen hanya judul/deskripsi, tanpa logo/nama badan usaha maupun
   pencetak; inventory memakai logo NTS/TULOLA/PT. NAPAK TILAS SENI;
   order memakai logo NTS/TULOLA dan identitas divisi. Margin, ukuran font,
   timestamp (WIB hanya inventory/order), bahasa label dan teks footer berbeda.
   Ketiganya menempatkan header dokumen sekali di awal dan footer sekali di akhir,
   tanpa nomor halaman. PNG halaman kedua laporan/inventory hanya mengulang
   kepala tabel, tanpa identitas dokumen/periode. Order panjang 8 halaman masih
   mencetak footer “Maks. 2 Lembar”; tidak ada pembatasan dua halaman.
   Gunakan kerangka identitas bersama, metadata konsisten dan nomor X/Y;
   orientasi portrait/landscape boleh mengikuti kebutuhan masing-masing dokumen.

## Verifikasi audit awal dan batas

- `php artisan test --compact tests/Feature/Central/ManagementReportTest.php tests/Feature/Central/InventoryStockReportTest.php tests/Feature/Central/PurchaseOrderPrintTest.php`:
  **24 passed / 1195 assertions**, exit 0; dijalankan di luar sandbox karena
  pembacaan `vendor/autoload.php` diblokir di dalam sandbox.
- Probe PHPUnit sementara menggunakan fixture `reportScenario` dengan SQLite
  in-memory: **1 passed / 10 assertions**, exit 0. Probe meminta PDF kesembilan
  jenis laporan dan order, serta membuat PDF inventory terfilter dan stress layout.
  Probe memeriksa respons, bukan assertion bahwa temuan sudah diperbaiki.
- Poppler `pdfinfo` dan `pdftoppm`, ekstraksi teks `pypdf`, inspeksi PNG:
  order pendek halaman 1/2; inventory kosong; rekap pendek; halaman kedua
  rekap/inventory panjang dan halaman terakhir order panjang.
- Stress layout menduplikasi baris di memori, bukan membuat transaksi:
  rekap 110 baris/5 halaman, inventory 55 baris/3 halaman, order 90 baris/8 halaman.
  Summary stress sengaja tidak dihitung ulang; angka stress bukan bukti kesalahan
  agregasi aplikasi. Sampel/intermediate merupakan fixture sementara, bukan data operasional.
- Kesembilan endpoint PDF laporan berhasil; inspeksi visual mendalam memakai
  tiga template bersama, bukan setiap kombinasi jenis/filter/nama panjang.
- `pdftotext` tidak tersedia; ekstraksi diganti `pypdf`. Poppler memberi warning
  display font Symbol/ArialUnicode pada order; teks utama terbaca pada PNG.
- Percobaan pertama filter test dengan `|` gagal pada wrapper php.bat; diulang
  dengan daftar file. Satu permintaan eskalasi sempat gagal karena batas usage
  approval reviewer; percobaan lanjutan setelah instruksi pengguna berhasil.
- Tidak menjalankan migrasi/seeder/database aplikasi, deploy atau pengiriman email.
  Full CI/build tidak diulang karena pekerjaan hanya audit dan dokumentasi.

## Verifikasi setelah perbaikan

- Gate final `composer ci:check` exit 0: TypeScript/Pint lulus, PHPStan 0 error,
  63 frontend test / 245 assertions dan 214 feature test / 2817 assertions lulus,
  tanpa gagal/skip. `bun run build` exit 0: 2379 modul / 7,47 detik.
- Tiga checkpoint strict, tautan dokumentasi lokal dan `git diff --check` lulus;
  diff source/template/test ditinjau. Sampel PDF/probe sementara dibersihkan.

- Regresi sebelum perbaikan mereproduksi kegagalan KPI/filter, pencarian kategori,
  standar toko nol, sumber konsolidasi dan halaman kosong. Suite terarah setelah
  perubahan lulus: 28 test / 1225 assertions (sebelum tambahan assertion identitas
  bersama dan penghapusan deskripsi untuk sembilan laporan).
- Probe final menggunakan SQLite in-memory: 1 test / 11 assertions lulus.
  Sebanyak 17 sampel PDF mencakup sembilan jenis laporan, inventory normal/kosong,
  order konsolidasi, nama panjang serta stress pagination ketiga template.
- Ekstraksi pypdf memverifikasi header, badan usaha, timestamp WIB, pencetak,
  footer dan nomor X/Y pada seluruh halaman 17 sampel. PDF order pendek satu halaman.
  Stress: order 60 baris/4 halaman, inventory 70 baris/5 halaman, rekap 70 baris/5
  halaman. Baris stress diduplikasi di memori untuk layout, bukan transaksi nyata.
- Inspeksi PNG mencakup sembilan laporan, seluruh halaman stress awal serta render
  akhir metadata, nama panjang, inventory kosong dan halaman lanjutan. Tidak ada
  tabrakan header/footer dengan tabel atau pemotongan teks pada sampel yang diperiksa.
- Full CI percobaan awal berhenti pada probe sementara yang terpindai Pint; probe
  dipindahkan ke temp eksternal. PHPStan menemukan dua kontrak tipe baru, lalu Pint
  meminta alignment PHPDoc; semuanya diperbaiki tanpa ignore/baseline tambahan.

## Pemusatan direktori Blade — 2026-11-29

- Gate pemindahan final: composer ci:check exit 0; 214 feature / 2817 assertions,
  63 frontend / 245 assertions lulus tanpa gagal/skip, TypeScript/Pint lulus dan
  PHPStan 0 error. Build exit 0: 2379 modul / 9,26 detik.

- Tujuh template dipindahkan ke `resources/views/pdf/`: `layout.blade.php`,
  `header.blade.php`, `footer.blade.php`, `context.blade.php`,
  `management.blade.php`, `inventory-stock.blade.php` dan `order.blade.php`.
- Semua PDF tetap memakai service `PdfDocument`. View `pdf.management`,
  `pdf.inventory-stock` dan `pdf.order` juga dipakai endpoint cetak HTML.
  Referensi view/extends/include dan assertion test sudah diperbarui;
  pencarian source tidak menemukan referensi namespace Blade lama.
- Test terarah setelah pemindahan: 28 passed / 1261 assertions, exit 0.
  Tidak ada perubahan layout atau data dari pemindahan file ini; inspeksi visual
  pada bagian sebelumnya tetap berlaku. Tidak menjalankan mutasi database aplikasi.

## Langkah berikutnya

QA operator dengan dokumen operasional dan printer yang dipakai pengguna.
Inspeksi ini membuktikan fixture serta PDF Dompdf lokal, bukan penerimaan operator,
seluruh kombinasi data produksi, atau hasil cetak fisik. Tidak ada perubahan schema,
dependensi baru, migrasi/seeding database aplikasi, deploy atau pengiriman email.
