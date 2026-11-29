# Purchasing reconciliation history

### Current working-tree reconciliation — 2026-11-06

Pengguna meminta commit dan push seluruh perubahan working tree, termasuk
perubahan lokal yang sebelumnya dipertahankan. Persiapan hanya merapikan whitespace
pada CSS welcome dan halaman inventory; tidak mengubah aturan bisnis, schema,
dependensi atau data aplikasi. Kemampuan aktual modul mengikuti rekonsiliasi
2026-11-05 di bawah. Hasil preflight akhir dicatat pada panduan pengembangan.


### Current working-tree reconciliation — 2026-11-05

Filter PR pusat/toko, order pusat, bank permintaan toko dan daftar penerimaan toko
kini menggunakan input DD/MM/YYYY yang konsisten, bukan locale native browser.
Form tanggal kebutuhan PR reguler/khusus dan edit target penerimaan order juga
memakai `DateInput`; callback dan payload tetap ISO. Tanggal penerimaan dipisah
menjadi tanggal DD/MM/YYYY dan jam, tetapi data `received_at` tetap datetime lokal.
Default filter bulan kalender tidak berubah. QA browser membuktikan pilihan
27/11/2026 terkirim sebagai 2026-11-27 dan Reset kembali 01/11–30/11/2026.
Pengujian render frontend lulus 15 test / 45 assertions; tidak menyimpan data
transaksi nyata untuk QA ini. Perubahan awal transform Form GET yang menghasilkan
tanggal kosong ditemukan saat QA dan diganti hidden input ISO pada komponen.

Baseline dilanjutkan dengan perbaikan otorisasi Bank Permintaan: pembuatan order
kini memakai `PurchaseOrderPolicy::create`, sehingga Management tetap dapat
membaca tetapi tidak membuat order. Prop `canCreateOrder` membatasi kontrol React.
Regresi HTTP membuktikan kegagalan sebelum perbaikan (302 alih-alih 403), lalu
memverifikasi Management ditolak dan Purchasing tetap diizinkan. Kontrak integer,
inferensi Eloquent, dan agregasi kuantitas pada cetak order juga diperbaiki.
Detail hasil verifikasi terbaru ada pada baseline bersama.

Instruksi lanjutan pengguna mengaktifkan reservasi sejak pengajuan.
`CentralStockAvailability` menghitung stok bebas dari saldo fisik dikurangi PR
`SUBMITTED` dan outstanding alokasi order `DRAFT`/`ORDERED`/`PARTIALLY_RECEIVED`.
Submit langsung, submit draft, update-submit dan prop `central_stock` formulir
memakai hitungan yang sama. Submit/approval memeriksa ulang dalam transaksi dengan
row lock dan locking read untuk menghindari snapshot reservasi lama di MySQL.
Tidak ada schema/dependensi baru atau mutasi database aplikasi pada tugas ini.

Pengujian lanjutan atas permintaan pengguna memperluas `StockReservationTest`
dari 5 menjadi 13 skenario. Tambahan meliputi dua PIC berbeda, permintaan banyak
item, alokasi barang yang sama pada order gabungan, perlindungan cadangan toko
lain, pengecualian SPECIAL, saldo pusat hilang, baris draft lama duplikat, serta
pemeriksaan ulang action setelah stok formulir berubah. Pengujian terarah lulus
13/13 dengan 159 assertions; tidak ditemukan kegagalan produk pada skenario baru.
CI lanjutan lulus: 193 test / 1697 assertions, 0 gagal/skip, TypeScript/Pint lulus,
PHPStan 0 error; build frontend lulus. Database uji tetap SQLite in-memory.

Perbaikan UX berdasarkan dua screenshot pengguna: toast lokal duplikat pada form
dan submit halaman detail dihapus. Notifikasi global hanya menampilkan satu pesan
utama; ringkasan stok yang sudah memiliki error per kolom tidak diulang. Input
jumlah reguler dibatasi integer 1..stok tersedia (termasuk paste dan ganti barang),
kosong/hanya-baca saat stok 0 atau belum memilih barang, serta menampilkan error
jumlah pada kolom terkait. Tampilan nilai juga dihitung ulang dari stok prop terbaru
agar state formulir yang dipertahankan tidak menampilkan jumlah di atas batas.
Form mencegah penyimpanan/pengajuan baris stok kosong; pilih barang lain atau hapus
baris tersebut. Kontrak server untuk draft dan reservasi tidak diubah.
Tujuh test Bun frontend lulus (15 assertions); CI backend tetap 193 test / 1697
assertions lulus, TypeScript/Pint/PHPStan lulus. Uji browser dicoba tetapi alat
Computer Use berhenti karena tidak dapat memastikan URL Chrome di Windows;
hasil klik/visual sesudah perbaikan belum terverifikasi.

Review sebelum push menemukan `onSubmit` kustom ditimpa oleh implementasi
`Form` Inertia yang terpasang. Guard stok kosong dipindahkan ke `onBefore`
agar `false` benar-benar membatalkan visit. Dua regresi render komponen ditambahkan
di `tests/Frontend/request-form.test.tsx`: input stok 0 kosong/hanya-baca dan guard
membatalkan, sedangkan draft dengan jumlah 99/stok 2 menampilkan batas 2 dan lolos
guard. Ini pengujian render/kontrak props dengan mock Inertia, bukan QA browser.
Suite frontend kini 9 test / 26 assertions dan masuk gate `composer ci:check`.

Review lanjutan mereproduksi race edit draft terlambat: action penyimpanan dapat
mengganti item/jumlah pada PR yang sudah `SUBMITTED` setelah policy awal membaca
`DRAFT`. `SavePurchaseRequestDraft` kini mengambil ulang PR dengan row lock dan
menolak status selain `DRAFT` di dalam transaksi sebelum menulis atau menghapus
item. Regresi awal gagal 1/1, lalu seluruh 14 skenario reservasi lulus dengan
164 assertions. Regresi mensimulasikan model draft kedaluwarsa sesudah submit;
ini belum merupakan pengujian dua proses MySQL berjalan serentak.

Verifikasi final review: `composer ci:check` lulus dengan 194 feature test /
1702 assertions serta 9 frontend test / 26 assertions, tanpa gagal/skip.
TypeScript/Pint lulus, PHPStan 0 error dan build lulus (2358 modul, 4.57 detik).
Preflight pengecualian bootstrap lulus; tidak melakukan commit atau push.
