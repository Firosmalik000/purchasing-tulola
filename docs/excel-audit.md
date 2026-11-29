# Audit Excel — 2026-11-29

Status akhir: temuan data dan format di bawah sudah ditangani pada working tree.
Ekspor sembilan laporan manajemen, inventory dan bank permintaan sekarang memakai
`app/Services/ExcelDocument.php` sebagai pembuat workbook bersama. Bagian temuan
awal berikut dipertahankan sebagai riwayat sebelum perbaikan.

## Implementasi setelah perbaikan

- `ExcelDocument` membuat XLSX asli melalui PhpSpreadsheet. Action/service modul
  menyusun data, lalu menyerahkan format workbook dan unduhan ke service bersama.
- Logo NTS, TULOLA/PT. NAPAK TILAS SENI, judul, pencetak, waktu WIB,
  periode dan konteks filter disatukan. Deskripsi pengantar tidak ditambahkan.
- Lebar kolom terbatas, wrap text dan tinggi baris menyesuaikan teks; zebra/border,
  format integer/Rp, freeze pane dan autofilter konsisten. Filter hanya meliputi
  header/baris data, tidak mencakup ringkasan atau placeholder kosong.
- Semua workbook memakai A4 landscape, fit satu halaman lebar/tanpa batas tinggi,
  area cetak eksplisit, header yang berulang dan footer Halaman X/Y. Format footer
  cetak menggunakan field Excel &P/&N. Nomor halaman terlihat pada mode cetak.
- Inventory memakai total_value tersimpan, sama dengan PDF. Nilai detail dan
  ringkasan merupakan snapshot numerik sistem, termasuk nol pada dataset kosong;
  tidak menghitung ulang valuasi dari HPP rata-rata integer yang dibulatkan.
- Konteks kategori/status dan pengesahan inventory kini ikut workbook. Ringkasan
  currency laporan manajemen mempertahankan format Rp. Bank mempertahankan
  kuantitas/filter/scope, spesifikasi dan tanggal sumber; CSV tidak diubah.
- Header cache unduhan no-store dipertahankan melalui renderer bersama.

## Temuan awal sebelum perbaikan

## Sinkronisasi data

- **P2 — Valuasi inventory dapat berbeda dari PDF.**
  `InventoryStockReportService.php:333` mengisi nilai baris dengan formula qty × HPP,
  sedangkan PDF memakai `total_value` tersimpan dari payload. Probe workbook:
  qty 3, HPP integer 333, `total_value` 1000 menghasilkan Excel 999, PDF 1000.
  KPI Excel tetap 1000 sehingga detail/total formulanya juga dapat berbeda dari KPI.
- **P2 — Inventory kosong membentuk circular reference.**
  Pada nol baris, total berada di F9/K9 sementara formula menjadi
  `=SUM(F9:F9)` dan `=SUM(K9:K9)`. Autofilter A8:L9 juga mencakup baris total.
  Terbukti dari workbook yang disimpan dan dibaca ulang. Bank Permintaan sudah
  mempunyai guard kosong yang mengisi angka nol; guard inventory belum tersedia.
- **P2 — Konteks filter inventory tidak selengkap PDF.**
  PDF membawa kategori/status dari `report.context`, tetapi Excel hanya menulis
  lokasi, waktu, pencetak dan pencarian. Probe kategori ATK/status Perlu Restock
  membuktikan metadata filter tersebut tidak masuk ke blok header Excel.

Laporan manajemen memakai `BuildManagementReport` yang sama dengan PDF untuk
baris, kolom, konteks dan ringkasan. Suite kontrak ekspor seluruh jenis laporan
lulus; itu tidak membuktikan seluruh angka pada database operasional.

## Kerapian dan konsistensi format

- **P2 — Header/footer belum mengikuti identitas PDF bersama.**
  Laporan manajemen hanya menulis judul/periode dan tidak menampilkan identitas
  badan usaha/pencetak secara umum; inventory dan bank mempunyai banner berbeda.
  Ketiga pembuat workbook tidak memakai komponen format bersama. Header/footer
  cetak Excel tidak diisi, sehingga nomor halaman/identitas berulang belum tersedia.
- **P2 — Pengaturan cetak belum seragam.**
  Workbook manajemen hasil probe memakai orientation `default`, paper size 1
  (Letter), print area kosong dan baris berulang [0,0]. Inventory/bank mengatur
  A4 landscape, tetapi tidak mengaktifkan fit-to-page, print area maupun baris
  header berulang. Pada inventory probe, fit width 1 adalah nilai default dan
  `fit_to_page=false`, sehingga tidak membuktikan muat satu halaman lebar.
- **P2 — Lebar kolom/baris belum menangani teks panjang dengan baik.**
  Ketiganya memakai autosize tanpa batas lebar. Inventory menetapkan tinggi baris
  20 dan bank 22 tanpa wrap text; risiko lembar sangat lebar atau teks banyak baris
  terpotong. Pada laporan manajemen, metadata setelah tabel menempati kolom A/B
  dan ikut memengaruhi autosize. Ini temuan konfigurasi source, belum QA visual
  di Microsoft Excel/LibreOffice atau printer nyata.
- Ringkasan currency manajemen kehilangan format Rp: loop ringkasan mengambil
  `value`/`label` dan memberi format angka umum, sedangkan PDF memakai format currency.
  Inventory juga belum menyertakan blok pengesahan yang ada pada PDF.

## Bukti audit awal

- Probe sementara memakai fixture SQLite in-memory dan service/action produksi
  untuk menyimpan workbook, kemudian `PhpSpreadsheet IOFactory` membaca ulang
  formula, nilai kalkulasi, metadata dan page setup: **1 passed / 3 assertions**.
- `php artisan test --compact tests/Feature/Central/ManagementReportTest.php tests/Feature/Central/InventoryStockReportTest.php tests/Feature/Central/BankRequestTest.php`:
  **36 passed / 1400 assertions**, exit 0. Test yang ada belum melindungi semua
  masalah formula/format di atas; pass suite bukan berarti temuan telah diperbaiki.
- JSON probe sementara dibersihkan setelah temuan dicatat. Tidak ada perubahan
  source/test aplikasi, schema, dependensi, migrasi/seeder database aplikasi,
  deploy atau pengiriman email. Full CI/build tidak diulang untuk audit dokumentasi.
- Pemeriksaan ini mengaudit struktur/data workbook dan konfigurasi source;
  kerapian visual seluruh keluaran Excel belum diverifikasi di aplikasi spreadsheet.

## Verifikasi setelah perbaikan

- Gate Excel final: `composer ci:check` exit 0; 217 feature / 2883 assertions,
  63 frontend / 245 assertions lulus tanpa gagal/skip; TypeScript/Pint lulus,
  PHPStan 0 error. `bun run build` exit 0: 2379 modul / 7,29 detik.
- Tiga checkpoint strict, tautan lokal, whitespace dan review diff lulus.

- Suite terarah `ExcelDocumentTest`, `ManagementReportTest`,
  `InventoryStockReportTest`, `BankRequestTest`: 39 passed / 1460 assertions sebelum
  tambahan assertion pembacaan workbook bank (enam assertion). Satu run awal gagal
  pada asumsi posisi header A4 dalam test pagination; test kini memverifikasi
  seluruh dataset/filter berdasarkan lokasi tabel, sesuai format baru.
- PHPStan awal menemukan tujuh kontrak nullable/single-model pada pemetaan bank;
  diperbaiki pada query dan akses relasi tanpa ignore/baseline tambahan.
- Fixture preview SQLite in-memory: 1 passed / 11 assertions; 14 XLSX dari service
  produksi (sembilan laporan, inventory normal/kosong/nama panjang, bank normal/
  kosong) diimpor dan dirender dengan runtime spreadsheet bawaan.
- Inspeksi PNG penuh/lembar kontak meninjau header, data, metadata, ringkasan,
  pengesahan, placeholder kosong dan wrap teks panjang. XML keempat belas XLSX
  memverifikasi header/footer, A4 landscape, fit-to-page, print titles/area,
  batas lebar kolom dan tidak adanya formula sirkular. Valuasi fixture 1000
  dipertahankan pada detail dan ringkasan, bukan berubah menjadi 999.
- Fixture/script/render disimpan di direktori temp eksternal, bukan root aplikasi.
  Percobaan awal staging sandbox tidak terlihat oleh proses PHP di luar sandbox;
  staging eksternal kemudian dibuat dari proses yang sama. Semua staging milik
  tugas dibersihkan saat handoff.

## Langkah berikutnya

QA operator di Microsoft Excel dan printer yang dipakai pengguna, terutama
keterbacaan laporan 13 kolom pada A4. Render workbook/konfigurasi cetak terverifikasi;
print preview native Excel, cetak fisik, seluruh kombinasi produksi dan penerimaan
operator belum dibuktikan. Tidak ada migrasi/seeding aplikasi, schema/dependensi
baru, deploy, commit/push atau pengiriman email.
