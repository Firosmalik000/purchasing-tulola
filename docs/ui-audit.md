# Audit UI dan sinkronisasi laporan

Tanggal penutupan pemeriksaan: 2026-11-29 (Asia/Jakarta).

## Temuan yang diperbaiki

| Temuan | Perbaikan dan bukti |
| --- | --- |
| Drawer PR dari Bank Permintaan kembali ke daftar PR biasa | Asal bank pusat/toko diizinkan secara eksplisit; query kembali dipertahankan. Test navigasi menolak URL luar dan lintas portal. |
| Filter laporan tidak membatasi semua tipe | Kategori Permintaan per Toko serta toko/kategori Order dan Outstanding diterapkan pada sumber data. Outstanding toko memakai alokasi dan penerimaan toko terkait. order_id diterapkan dan dipertahankan oleh form filter. |
| Rekap Excel tidak membawa konteks/ringkasan | Konteks filter, ringkasan numerik dan pengesahan ditambahkan setelah tabel. Autofilter hanya mencakup data. Sembilan tipe dibandingkan antara layar, cetak dan Excel, Semua Toko/toko terpilih, dengan page/per_page yang tidak memotong ekspor. |
| Metadata pagination bank tidak lengkap | Kedua portal memakai metadata paginator lengkap. Mutasi inventory mereset movement_page dan page saat ukuran berubah; default 20 terlihat. Tab inventory memakai total hasil, bukan jumlah halaman aktif. |
| Pilihan bank lintas halaman berbeda dari preview | Record pilihan disimpan lengkap; jumlah/toko preview dan ID payload sama. Filter baru membersihkan pilihan. |
| Error pembuatan PO menutup drawer | useForm mempertahankan error/isian; tutup/reset hanya pada sukses. Penerimaan toko mempertahankan state saat error. |
| Pemilih katalog memiliki kontrol Reset bersarang | Reset menjadi tombol saudara, hidden payload mengikuti disabled. Urutan keyboard mengikuti kelompok visual, pilihan memiliki semantik listbox/option, Enter hasil kosong tidak mengirim form. |
| Tujuan order konsolidasi hanya toko pertama | Semua toko unik ditampilkan pada detail/konfirmasi. Batal edit mereset ke nilai terakhir yang berhasil disimpan; error batal order tampil di drawer. |

## Matriks cakupan

| Menu/alur | Pemeriksaan otomatis | Bukti browser dan batas |
| --- | --- | --- |
| Katalog barang, kategori, satuan | Render kosong, field readonly, primitive tabel; feature master data | Detail tanpa input, edit/tambah barang, tambah/edit kategori dan satuan dibuka/ditutup tanpa simpan. |
| Supplier | Render kosong; feature CRUD master data | Tambah dibuka/ditutup. Tidak ada record lokal untuk memeriksa detail/edit melalui browser. |
| Toko dan PIC | Render kosong; feature toko/penugasan | Detail/edit, penugasan staf dan mode undang PIC diperiksa tanpa kirim undangan. |
| Pengguna | Render kosong; feature pengguna/otorisasi | Detail/edit dan mode manual tambah pengguna diperiksa tanpa simpan atau mengubah akses. |
| PR pusat | Form/readonly PR dan feature proses/status/otorisasi | Klik/Enter membuka detail, Review/Batal Review, drawer penolakan dan tutup ke daftar diperiksa. Tidak approve/reject transaksi lokal. |
| Bank Permintaan pusat | Seleksi lintas halaman, metadata, filter summary dan feature pembuatan order | Data lokal kosong; ekspor menu terbuka. Operasi pilihan/submit diuji dengan fixture, bukan transaksi lokal. |
| Order pusat | Model tujuan konsolidasi; feature workflow/otorisasi/ekspor | Detail/edit catatan/target, asosiasi submit form, konfirmasi kirim/batal, tutup diperiksa tanpa submit. |
| Inventory pusat | Render stok/mutasi kosong, URL dua paginator, feature inventory | Drawer stok, kolektif/tambah baris, rincian mutasi dan ukuran 20 ke 25 dari halaman 2 diperiksa. page dan movement_page kembali 1. Perubahan terakhir pemilih katalog belum diperiksa ulang di browser. |
| Laporan | Filter tanggal, model pagination, query ekspor; sembilan tipe dengan scope kosong dan kontrak cetak/Excel | Semua sembilan drawer dibuka/ditutup; stok besar dibatasi 15 baris. QA sebelumnya membuktikan ganti ukuran, filter PP, detail Enter dan URL ekspor tetap. Layout PDF tidak diaudit visual ulang. |
| PR, bank, order/penerimaan dan inventory toko | Render kosong, form multipart/read-only, kuantitas, test feature portal toko/receipt/reservasi/otorisasi | Login PIC demo A berhasil; dashboard tampil tetapi daftar PR 403 karena tidak ada penugasan toko aktif. Tidak mengubah penugasan untuk pengujian. Interaksi create/edit/receive sebagai PIC yang ditugaskan masih pending. |
| Dashboard pusat/toko | Feature dashboard dan simulasi fixture | Dashboard PIC demo A dibuka, angka nol sesuai tanpa penugasan. Pergantian periode browser belum diulang untuk semua peran. |
| Profil, keamanan, appearance dan auth | Review source form/state dan suite Auth/Settings pada gate penuh | Tidak mengubah password, 2FA, passkey, email, role atau akun. QA browser pengaturan tidak dilakukan. |

## Gate akhir

- `composer ci:check`: 203 feature test / 2683 assertions, 48 frontend test /
  188 assertions; TypeScript/Pint lulus, PHPStan 0 error. Tidak ada gagal/skip.
- `bun run build`: lulus, 2373 modul / 16.47 detik.
- Empat checkpoint strict dan `git diff --check`: lulus.

## Batas dan langkah berikutnya

Audit ini tidak menyatakan aplikasi bebas seluruh kemungkinan bug. Test frontend terdiri
atas model murni, kontrak kontrol dan render komponen; belum merupakan E2E lengkap
untuk setiap kombinasi status/peran. Feature test memakai SQLite in-memory, bukan
bukti konkurensi MySQL. Tidak menjalankan migration/seeder, menyimpan transaksi lokal,
mengirim email nyata, commit, push atau deploy.

Lanjutkan QA browser dengan PIC yang sudah ditugaskan ke toko aktif dan fixture
transaksi yang disetujui untuk create/edit/submit/receipt. Periksa ulang keyboard/reset
pemilih katalog, layout PDF panjang dan alur pengaturan akun. Tidak perlu memperluas
izin akun demo atau membuat data aplikasi untuk menutup laporan audit.

Pada sesi browser PIC terakhir, menu akun tidak berubah setelah klik/Enter dan
reload. Penyebab belum berhasil diisolasi antara sesi/tool browser dan aplikasi;
hal ini tetap merupakan pemeriksaan terbuka, bukan klaim telah diperbaiki. Tidak
mengubah komponen dropdown tanpa reproduksi penyebab yang dapat dibuktikan.
