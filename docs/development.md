# Pengembangan dan pemeliharaan checkpoint

## Memulai

Baca [indeks](context/README.md) dan checkpoint terkait. Periksa `git status --short`,
lalu telusuri route, Form Request/policy, action/service, halaman dan test yang
relevan. Untuk pekerjaan lintas layer, baca sedikitnya dua referensi source yang
berdekatan agar pola dan batas data dipahami.

Catat rencana singkat untuk perubahan yang tidak sederhana. Jangan menganggap
contoh dalam skill sebagai aturan bisnis proyek; kontrak saat ini direkam pada
checkpoint dan harus cocok dengan kode/test.

## Setup dan perintah

PHP minimal 8.3, Composer dan Bun 1.4.4 diperlukan. `composer setup` adalah
bootstrap awal yang juga membuat key dan menjalankan `migrate --force`; jalankan
hanya pada lingkungan/database yang memang diotorisasi untuk setup. Jangan
menjalankannya sebagai pemeriksaan rutin pada database yang sudah berisi data.

| Tujuan | Perintah | Catatan |
| --- | --- | --- |
| Dependensi frontend | `bun install --frozen-lockfile` | Ikuti lockfile yang ada |
| Pengembangan | `composer dev` | Menggunakan perintah dev Laravel |
| Vite saja | `bun run dev` | Konfigurasi saat baseline menggunakan port 5174 |
| TypeScript | `bun run check` | Alias `bun run types:check` memanggil pemeriksaan yang sama |
| Test frontend | `bun run test:frontend` | Bun menjalankan `tests/Frontend`, termasuk render/kontrak form PR |
| Format PHP tanpa perubahan | `composer lint:check` | Pint `--test` |
| Analisis PHP | `composer types:check` | PHPStan/Larastan |
| Test terarah | `php artisan test --filter=InternalPurchasingWorkflowTest` | Pilih filter sesuai perubahan |
| Backend lengkap | `composer test` | Clear config, Pint, PHPStan, lalu feature test |
| Gate CI lokal | `composer ci:check` | TypeScript dua kali lewat alias, test frontend, lalu `composer test` |
| Build frontend | `bun run build` | Generate Wayfinder lalu Vite; perlu akses font yang dikonfigurasi bila belum tercache |
| Diff whitespace | `git diff --check` | Review juga file baru dan status akhir |

`phpunit.xml` mengonfigurasi `APP_ENV=testing`, SQLite `:memory:`, mail array,
cache/session array, serta queue sync. Feature test menggunakan database pengujian;
jangan mengganti konfigurasi itu dengan database aplikasi. Workflow
`.github/workflows/tests.yml` memakai PHP 8.4, Node 22, Bun 1.4.4,
`composer setup`, lalu `composer ci:check`.

Simulasi dashboard lokal dan akun DEMO dijelaskan di [README](../README.md#simulasi-dashboard-lokal).
Seeder/checker bukan pemeriksaan tanpa efek samping: seeder menambah data dan
checker mengakses aplikasi lokal serta menulis report. Tidak dijalankan pada
database aplikasi untuk tugas dokumentasi ini.

## Memperbarui checkpoint

1. Pilih checkpoint pemilik modul; untuk perubahan lintas modul perbarui semuanya yang terdampak.
2. Tambahkan atau rekonsiliasi `### Current working-tree reconciliation — YYYY-MM-DD` dengan tanggal Asia/Jakarta. Gabungkan pekerjaan pada tanggal yang sama agar tidak ada dua status aktif yang bertentangan.
3. Tulis perilaku aktual dan rujukan source/test. Bedakan fakta source, hasil test, keputusan pemilik, serta hal yang belum diverifikasi.
4. Catat batas scope, invariant, hasil perintah beserta jumlah pass/skip/fail bila tersedia, status deploy/QA, pertanyaan terbuka, dan satu langkah berikutnya.
5. Sinkronkan indeks ketika kepemilikan modul, hasil baseline, atau status lintas modul berubah. Status terkini tidak boleh hanya disembunyikan dalam laporan historis.
6. Validasi struktur, tautan lokal, dan diff. Jangan menaikkan klaim bukti hanya karena format dokumen lolos.

Dengan skill global kantor terpasang, contoh validasi PowerShell:

```powershell
$checkpointValidator = Join-Path $env:USERPROFILE '.codex/skills/project-governance/scripts/validate_checkpoint.py'
$checkpointFiles = Get-ChildItem docs/context/checkpoint/*.md | Select-Object -ExpandProperty FullName
python $checkpointValidator --strict $checkpointFiles
git diff --check
```

## Baseline verifikasi 2026-11-05

Lingkungan pemeriksaan: Windows, PHP CLI 8.5.12 dan Bun 1.4.4; branch `main`,
HEAD `0cb4408` dengan working tree perbaikan. Perubahan awal pengguna pada
`.env.example` dan `vite.config.ts` dipertahankan. Hasil berikut merupakan
verifikasi terbaru setelah perbaikan, bukan status deployment.

| Pemeriksaan | Hasil aktual |
| --- | --- |
| `composer ci:check` (di luar sandbox) | Exit 0; TypeScript, Pint, PHPStan, dan seluruh feature test lulus |
| TypeScript di dalam CI | `bun run check` dan `bun run types:check` selesai tanpa error |
| Pint di dalam CI | Lulus; output tidak menyediakan jumlah file |
| PHPStan di dalam CI | 0 error pada konfigurasi level 7 dengan baseline yang masih ada; script memakai `--memory-limit=512M` |
| Feature test di dalam CI | 180 passed, 0 skipped, 0 failed; 1538 assertions; 17.618 detik |
| `bun run build` | Exit 0; Wayfinder dan Vite berhasil, 2356 modul ditransformasi; Rolldown memberikan informasi waktu plugin |
| Validator checkpoint `--strict` | 4/4 checkpoint lulus, masing-masing 6/6 bagian wajib |
| Tautan Markdown lokal | File dan anchor dokumentasi diperiksa |
| `git diff --check` | Lulus |

### Perbaikan dan bukti regresi

- Sebanyak 51 temuan aktif PHPStan sebelum perbaikan telah diselesaikan. Metadata
  model kuantitas diselaraskan dengan cast integer dan relasi nullable aktual;
  query Eloquent, kontrak list enum, agregasi receipt cetak, dan akses properti
  diperbaiki. Helper privat yang tidak dipakai dihapus.
- Filter stok mempertahankan perhitungan yang ada dengan status ternormalisasi
  dan parameter binding ID toko. Tidak ada perubahan schema/dependensi.
- Sebelas pengecualian baseline yang menjadi tidak relevan dihapus. Tidak ada
  penambahan baseline/ignore baru atau penurunan level PHPStan. Baseline lain
  yang sudah ada sebelum tugas ini masih dipakai; hasil 0 error tidak berarti
  repositori sudah bebas seluruh utang analisis statis yang dikecualikan.
- Test baru membuktikan role Management sebelumnya dapat membuat order dari Bank
  Permintaan (HTTP 302 ketika seharusnya 403). Endpoint kini memakai policy order;
  UI memakai `canCreateOrder`. Dua regression test memverifikasi Management hanya
  membaca dan Purchasing tetap dapat membuat order.
- Pada perbaikan awal, perilaku stok pusat kurang sempat dipertahankan sesuai pilihan pengguna. Instruksi berikutnya menggantinya dengan reservasi sejak submit dan penolakan penerimaan saat stok fisik pusat kurang. Lihat [batas inventory](context/checkpoint/inventory.md#approved-invariants-and-boundaries).

### Seeder stok manual

`LocalStockSeeder` hanya berjalan di local/testing dan tidak dipanggil otomatis
oleh `DatabaseSeeder`. Tiga feature test baru (22 assertions pada run terarah)
memverifikasi saldo dan ledger, idempotensi setelah saldo diubah, perlindungan
master item/standar, pengecualian data DEMO/inactive serta penolakan production.
Perintah dan skenario manual dijelaskan pada [README](../README.md#stok-untuk-pengujian-manual).
CI lengkap setelah penambahan seeder lulus dengan 180 test / 1538 assertions.

### Riwayat hambatan lingkungan

Percobaan awal dalam sandbox tidak dapat membaca konfigurasi PHPStan/bootstrap
PHPUnit. Pemeriksaan di luar sandbox berhasil menjalankan test. PHPStan awalnya
kehabisan memori 128 MB; script Composer kini menetapkan 512 MB. CI pertama saat
perbaikan juga menemukan dua file lama yang belum sesuai Pint; koreksi format
serta import diterapkan dan CI lengkap kemudian lulus.

Suite berisi 31 file feature test dan 180 metode test. `phpunit.xml` mendaftarkan
suite Feature; belum ada direktori `tests/Unit` atau test frontend/browser otomatis
yang ditemukan di `resources` dan `tests`. Persentase code coverage tidak diukur.
Feature test mencakup skenario yang tertulis, bukan seluruh kombinasi input dan
concurrency. Seeder stok manual dijalankan atas permintaan pengguna pada MySQL
lokal: 64 saldo baru serta 64 audit mutasi untuk HO-JKT dan PP. Ringkasan saldo
diperiksa sesudah seeding. Tidak ada deploy, migrasi database aplikasi, pengiriman
email nyata, atau QA browser manual oleh agent dalam tugas ini.

## Verifikasi reservasi stok — 2026-11-05

- `php artisan test --compact --filter=StockReservationTest`: sebelum perbaikan,
  3 gagal dan 2 lulus (22 assertions), membuktikan pengajuan kedua, approval dan
  pengajuan setelah penerimaan parsial belum dibatasi reservasi. Sesudah perbaikan
  awal, 5/5 lulus (49 assertions); assertion tambahan kemudian ikut CI lengkap.
- `composer ci:check` akhir: exit 0, TypeScript/Pint lulus, PHPStan 0 error,
  185 passed / 0 skipped / 0 failed, 1594 assertions, 11.541 detik pada feature test.
- `bun run build`: exit 0, Wayfinder/Vite berhasil, 2356 modul, 7.88 detik.
- Percobaan test dalam sandbox gagal membaca `vendor/autoload.php`; test dan CI
  dijalankan di luar sandbox dengan SQLite in-memory. CI pertama berhenti karena
  urutan import Pint; PHPStan terarah kemudian menemukan satu penggunaan nullsafe
  yang tidak diperlukan. Keduanya diperbaiki tanpa menambah baseline/ignore.
- Tidak menjalankan migrasi, seeding, koreksi data aplikasi, deploy, atau email
  nyata. Uji konkurensi MySQL dan QA browser belum dilakukan. Permintaan/order
  lama otomatis ikut hitungan reservasi; data historis tidak dikoreksi otomatis.

## Pengujian menyeluruh lanjutan — 2026-11-05

- `StockReservationTest.php` diperluas dari 5 menjadi 13 skenario. Pengujian
  menambahkan dua PIC berbeda, banyak item, alokasi gabungan, SPECIAL, saldo pusat
  hilang, draft lama duplikat dan action dengan snapshot formulir kedaluwarsa.
  Tidak ada perubahan kode produksi atau dependensi pada tugas pengujian ini.
- `php artisan test --compact --filter=StockReservationTest`: 13 passed,
  159 assertions, 17.912 detik. Output sempat tertunda; run diagnostik
  `php artisan test --filter=StockReservationTest --debug` juga lulus 13/13,
  159 assertions, 1.857 detik; tidak ditemukan test macet atau gagal.
- `composer ci:check`: exit 0; 193 passed / 0 skipped / 0 failed,
  1697 assertions, 21.392 detik pada feature test. TypeScript dan Pint lulus;
  PHPStan level 7 dengan baseline yang ada melaporkan 0 error.
- `bun run build`: exit 0; 2356 modul, 8.91 detik; informasi waktu plugin
  Rolldown tetap muncul tanpa kegagalan build.
- Pengujian memakai SQLite in-memory dan mail array, tanpa mutasi data aplikasi,
  migrasi database aplikasi, pengiriman email nyata atau deployment. Xdebug/PCOV
  tidak tersedia pada PHP CLI sehingga persentase coverage tidak diukur. Belum
  ada pengujian browser atau proses pengajuan serentak pada MySQL.

## Batas penerimaan

### Perbaikan UX validasi PR — 2026-11-05

- Dua screenshot pengguna membuktikan toast stok ganda dan input yang dapat
  melebihi stok tersedia. Toast lokal form/detail dihapus; hook global membuang
  pesan duplikat dan menampilkan satu pesan utama. Input reguler dibatasi stok
  tersedia, termasuk saat barang diganti, paste dan prop stok diperbarui.
- `bun test tests/Frontend/request-validation.test.ts`: 7 passed / 0 failed,
  15 assertions. Test frontend ini memakai runner bawaan Bun, tanpa dependensi baru.
- `composer ci:check`: exit 0; 193 passed / 0 skipped / 0 failed,
  1697 assertions, 12.754 detik. TypeScript, Pint dan PHPStan lulus (0 error).
- `bun run build` setelah perbaikan awal: exit 0, 2358 modul, 6.33 detik.
  Tidak ada perubahan server, schema, dependensi atau data operasional.
- Computer Use mencoba memeriksa jendela Chrome form PR tetapi alat menghentikan
  akses karena URL Windows tidak dapat dipastikan. QA browser setelah perubahan
  belum terverifikasi; screenshot pengguna hanya membuktikan kondisi sebelum fix.

### Review sebelum push — 2026-11-05

- Pemeriksaan source paket Inertia yang terpasang membuktikan prop `onSubmit`
  ditimpa handler internal. Guard form PR dipindahkan ke `onBefore`, yang mendukung
  pembatalan visit melalui `false`; dua test render komponen ditambahkan.
- `bun test tests/Frontend`: 9 passed / 0 failed, 26 assertions. Dua test baru
  memeriksa input stok 0 yang kosong/hanya-baca dan penolakan guard, serta jumlah
  draft 99 yang ditampilkan 2 ketika tersedia 2. Inertia dimock pada render server;
  hasil ini tidak membuktikan interaksi browser secara end-to-end.
- `bun run test:frontend` kini menjadi bagian `composer ci:check` melalui script
  package/Composer, tanpa perubahan dependensi atau lockfile.
- Preflight skill `verify_ci.py --pm bun --dry-run .` menemukan `composer setup`
  sebagai langkah bootstrap. Runner preflight kemudian dipanggil via modul dengan
  langkah itu dikecualikan, karena mengganti APP_KEY dan menjalankan migrasi aplikasi.
  Seluruh langkah pemeriksaan tetap dijalankan: `composer ci:check` lulus dengan
  193 feature test / 1697 assertions, Pint/TypeScript lulus dan PHPStan 0 error;
  test frontend lulus 9/9; build lulus (2358 modul, 4.59 detik).
- Tidak ada commit, push, migrasi aplikasi, seeding atau email nyata. Perubahan
  `.env.example` dan `vite.config.ts` yang sudah ada dipertahankan. QA browser dan
  concurrency MySQL tetap belum terverifikasi.
- Review tambahan mereproduksi edit draft terlambat yang dapat mengubah jumlah
  PR setelah diajukan. Test
  `test_stale_draft_cannot_be_rewritten_after_it_has_been_submitted` gagal 1/1
  sebelum perbaikan; action kini memeriksa status dengan row lock dalam transaksi.
  `php artisan test --compact --filter=StockReservationTest` kemudian lulus
  14/14, 164 assertions, 1.980 detik. Simulasi model kedaluwarsa ini tidak mengganti
  pengujian konkurensi dua proses pada MySQL.

- Preflight final setelah perbaikan race draft: `composer ci:check` lulus,
  194 passed / 0 skipped / 0 failed, 1702 assertions, 14.682 detik pada feature
  test; frontend 9 passed / 0 failed, 26 assertions. TypeScript/Pint lulus,
  PHPStan 0 error. `bun run build` lulus (2358 modul, 4.57 detik).
  Validator strict 4/4 checkpoint lulus, 19 tautan lokal valid, `git diff --check`
  lulus. Tidak ada commit/push atau migrasi database aplikasi.

### Landing internal satu layar — 2026-11-05

- `resources/js/pages/welcome.tsx` disederhanakan ke identitas, sapaan, satu CTA
  dan footer. CSS welcome menyesuaikan ukuran judul dan jarak menurut tinggi layar;
  tidak mengubah route, autentikasi atau dependensi.
- `bun run check`: exit 0. `php artisan test --compact --filter=WelcomePageTest`:
  1 passed, 0 skipped/failed, 1 assertion, 0.643 detik. Tidak menambahkan test baru
  untuk perubahan tampilan yang rendah dampak ini.
- Browser in-app mode gelap diverifikasi pada 1280x720, 390x844 dan 844x390;
  `documentElement.scrollWidth/scrollHeight` sama dengan ukuran viewport pada
  ketiganya. Tampilan diperiksa lewat screenshot dan CTA tamu membuka `/login`.
  Viewport override dikembalikan ke default. Tema terang dan CTA sesi login belum
  diperiksa secara visual. Tidak memasukkan kredensial atau mengubah data aplikasi.
- `bun run build` final: exit 0, 2358 modul, 8.29 detik. Validator checkpoint
  platform `--strict` dan `git diff --check` lulus. CI backend penuh tidak diulang
  untuk perubahan halaman ini; hasil CI sebelumnya bukan bukti run baru.

### Efek visual welcome — 2026-11-05

- Polish CSS menambahkan ambient glow, grid memudar, teks gradasi, animasi masuk
  dan hover tombol. Seluruh efek dibatasi kelas welcome; dukungan reduced-motion
  dan fallback forced-colors disertakan, tanpa dependensi atau handler pointer.
- `bun run check` dan `bun run build` lulus; build 2358 modul, 10.68 detik.
  Validator checkpoint platform strict dan `git diff --check` lulus.
- Browser mode gelap: desktop 1280x720 dan ponsel 320x568 tanpa scroll vertikal
  maupun horizontal, tampilan diperiksa lewat screenshot. Viewport direset.
  Tema terang dan reduced-motion belum diuji visual. Tidak menambah test baru atau
  mengulang CI backend untuk efek CSS ini; tidak mengubah database aplikasi.

### Audit input tanggal — 2026-11-05

- Audit `resources/` tidak lagi menemukan native `type="date"` atau
  `type="datetime-local"` setelah 17 input tanggal dan satu input datetime diganti.
  `DateInput` membungkus kalender lokal dengan tampilan DD/MM/YYYY dan hidden
  payload/callback ISO. `DateTimeInput` menampilkan tanggal serta jam terpisah
  tanpa mengubah kontrak datetime lokal. Tidak ada dependensi atau schema baru.
- Browser Chrome memverifikasi pilihan 27/11/2026 menghasilkan query
  date_from=2026-11-27, Reset menampilkan 01/11/2026–30/11/2026, dan daftar order
  memakai format Indonesia yang sama. QA hanya filter GET, tanpa menyimpan data.
- `bun run test:frontend`: 15 passed / 0 failed, 45 assertions. Run awal sempat
  gagal karena assertion mengandalkan urutan atribut HTML disabled, lalu diperbaiki
  menjadi pemeriksaan atribut terpisah. Transform Form GET awal yang mengirim
  tanggal kosong ditemukan lewat browser dan diganti hidden input ISO.
- `bun run build`: exit 0, 2360 modul, 7.06 detik. `bun run check` lulus.
- `git diff --check` global menemukan whitespace di `resources/css/app.css:191`
  yang muncul dari perubahan di luar audit tanggal ini; source CSS pengguna tidak
  diubah. Pemeriksaan scope tanggal dicatat terpisah dari perubahan lokal lainnya.
- `composer ci:check` akhir: exit 0; 194 passed / 0 skipped / 0 failed,
  1702 assertions, 19.405 detik pada backend; frontend 15 passed / 0 failed,
  45 assertions. TypeScript/Pint lulus dan PHPStan 0 error. Empat checkpoint strict
  dan `git diff --check` yang dibatasi file audit tanggal lulus.

### Preflight push seluruh perubahan — 2026-11-06

- Pengguna mengotorisasi commit/push seluruh working tree, termasuk perubahan
  `.env.example` dan `vite.config.ts` yang sebelumnya dipertahankan. Branch `main`,
  remote `origin`; fetch selesai dan HEAD/origin/main tidak divergen sebelum commit.
- Preflight skill code-quality dijalankan via module runner dengan hanya bootstrap
  `composer setup` dilewati agar tidak mengganti APP_KEY atau memigrasi database
  aplikasi. Seluruh pemeriksaan CI dan build tetap dijalankan.
- `composer ci:check` lulus: 194 passed / 0 skipped / 0 failed, 1702 assertions,
  15.605 detik pada feature test; frontend 15 passed / 0 failed, 45 assertions.
  TypeScript dan Pint lulus, PHPStan 0 error.
- `bun run build` lulus: 2360 modul, 5.62 detik. Empat checkpoint strict lulus,
  23 tautan Markdown lokal valid, `git diff --check` global lulus setelah dua
  whitespace dibersihkan. Tidak ada perubahan perilaku pada perapian whitespace.
- Tidak menjalankan migrasi/seeding database aplikasi atau email nyata. QA browser
  lengkap dan pengajuan serentak di MySQL tetap memiliki batas bukti sebelumnya.
  Status commit/push dilaporkan dari hasil Git, bukan diasumsikan oleh dokumen ini.

Lulus pemeriksaan otomatis bukan persetujuan operator. Uji alur browser,
akurasi tampilan cetak/PDF/Excel, pengiriman SMTP nyata, concurrency database
deployment, backup/restore, dan deployment masih perlu bukti tersendiri.

## Drawer global — 2026-11-27

- `composer ci:check` di luar sandbox lulus: TypeScript, Pint, PHPStan 0 error;
  194/194 feature test, 1702 assertions, 46.052 detik; 19/19 frontend test,
  76 assertions, tanpa gagal/skip. Percobaan awal di dalam sandbox berhenti pada
  konfigurasi PHPStan yang tidak terbaca; tidak melonggarkan konfigurasi analisis.
- Setelah koreksi field akun manual, mode detail/review PR dan informasi stok, frontend
  dijalankan kembali: `bun run test:frontend` 19 passed / 0 failed, 76 assertions;
  `bun run check` lulus. Backend tidak diubah oleh koreksi tersebut.
- `bun run build` final lulus: 2365 modul, 12.59 detik; tidak menambah dependensi,
  schema, atau mengubah payload transaksi. Build awal juga lulus (14.34 detik).
- QA Chrome memakai sesi pusat yang sudah login: detail/review PR, detail/edit order
  dalam satu drawer, tambah/detail/edit barang, detail pengguna lalu form akun manual,
  kategori, serta tambah stok kolektif. Tombol submit footer terhubung dengan form
  yang benar. Drawer desktop 1280x609 memiliki header/footer di luar body scroll;
  pemeriksaan 390x844 membuktikan lebar penuh dan tanpa overflow horizontal.
  Detail PR pusat juga terbukti tanpa input/form; Review Permintaan membuka field
  keputusan, dan Batal Review mereset kuantitas percobaan dari 0 ke nilai awal 1.
  Query `/central/requests?status=SUBMITTED` tetap sesudah detail ditutup. Escape
  menutup panel kategori. Duplikasi import Form saat iterasi mode review sempat
  menghalangi pemuatan modul, lalu diperbaiki; QA review dan build final lulus.
- QA menemukan field password create tersembunyi setelah membuka detail pengguna;
  kondisi tampilan dibatasi ke edit, kemudian alur detail → tambah → password manual
  diperiksa ulang dan field tampil. Tidak memasukkan password atau membuat akun.
- Sesi pusat menerima 403 saat membuka portal toko; otorisasi tidak diubah.
  Create/edit/submit PR dan receipt dengan sesi PIC belum diuji browser. Test PR
  menggunakan render/kontrak props, termasuk detail tanpa input/form, jumlah historis
  saat stok nol, label select, nilai nol, payload ISO dan upload multipart.
- Server Vite awal tertahan saat optimasi; start di sandbox juga gagal resolve domain
  Herd. Vite di luar sandbox berhasil dan QA selesai. Tidak menjalankan migrasi,
  seed, submit/approval/receipt aplikasi, pengiriman email nyata, commit/push atau deploy.
- Validator checkpoint `--strict` lulus 4/4; 35 tautan dokumentasi lokal (termasuk
  anchor) valid; `git diff --check` lulus. Tidak ada persetujuan QA operator atau
  klaim kesiapan deployment.

## Penutupan refactor arsitektur — 2026-11-27

- Form PR toko dipisah ke komponen fitur stok/khusus dan tipe lokal; entry Inertia
  tetap di halaman. Pada working tree gabungan form menjadi 340 baris dari 871.
  Indeks/checkpoint aktif diringkas; riwayat tetap di `context/history/`.
- `composer ci:check` di sandbox berhenti karena konfigurasi PHPStan tidak terbaca;
  pengulangan `composer types:check` mengalami hal yang sama. Konfigurasi tetap.
  CI di luar sandbox exit 0: TypeScript/Pint lulus, PHPStan 0 error,
  194 passed / 0 failed / 0 skipped, 1702 assertions (20.061 detik); frontend
  19 passed / 0 failed, 76 assertions. Tidak memakai bootstrap `composer setup`.
- `bun run build`: exit 0, 2365 modul, 12.80 detik. Empat checkpoint strict,
  37 tautan lokal dan `git diff --check` lulus. Jumlah baris bukan pengukuran
  penghematan token; manfaatnya membatasi source yang perlu dibaca per tugas.
- Refactor drawer pengguna dipertahankan. Tidak mengulang QA browser, menjalankan
  migrasi/seeding aplikasi, mengirim email nyata, commit/push atau deployment.

## Klik baris dan drawer — 2026-11-27

- `DataTableRow` dipakai oleh 13 kelompok baris pada 12 halaman daftar operasional,
  serta komponen tabel laporan. Klik/Enter/Spasi membuka drawer yang sudah ada;
  stok pusat membuka penyesuaian stok, stok toko membuka create PR untuk toko
  terpilih, dan Bank Permintaan membuka detail PR asal. Tidak mengubah endpoint,
  hak akses, stok, integer, schema, dependensi atau payload transaksi.
- Preview foto sampel, konfirmasi hapus barang, penolakan PR, kirim dan batal order
  juga memakai drawer global; tidak ada import `ui/dialog` pada halaman operasional
  pusat/toko atau komponen common. Dialog autentikasi/pengaturan di luar modul
  operasional tidak diubah.
- `bun run check` lulus. `bun run build` lulus: 2366 modul, 18.14 detik.
  `composer ci:check` di luar sandbox lulus: 194 passed / 0 skipped / 0 failed,
  1702 assertions, 24.578 detik; PHPStan 0 error, Pint/TypeScript lulus.
  Frontend test dalam CI: 19 passed / 0 failed, 76 assertions; tidak menambahkan
  dependensi DOM/testing atau test yang hanya menyalin implementasi klik baris.
- QA Chrome sesi pusat: klik sel tanggal order membuka tepat satu drawer, Enter
  pada baris membuka detail, menu Aksi membuka menu tanpa drawer, klik nama barang
  membuka detail hanya-baca, dan klik stok membuka drawer penyesuaian. Rincian
  laporan diperiksa pada dua tipe laporan, mengikuti label/nilai kolom aktif.
  Tidak ada error console pada pemeriksaan tersebut.
- Bank Permintaan kosong pada sesi QA, sehingga isolasi checkbox belum diverifikasi
  browser. Portal PIC toko, Spasi dan pemilihan teks belum diuji browser; guard-nya
  tersedia pada source. Tidak submit transaksi, hapus data, kirim email, migrasi,
  seed, commit/push atau deploy. Perubahan working tree lain dipertahankan.
- Empat checkpoint lolos validator strict; tautan lokal/anchor dan whitespace
  diperiksa setelah rekonsiliasi. Tidak ada commit/push.

## Rekap cakupan toko — 2026-11-27

- `purchasing-request` tetap memakai PO nonbatal dan periode order_date, kini
  bernama Rekap Distribusi Purchasing. Default Semua Toko; store_id terpilih
  membatasi baris dan alokasi serta metadata. Filter kategori/kombinasi toko dan
  kategori tidak menyertakan PO/PR di luar baris hasil. Header kosong tetap
  menampilkan cakupan, periode dan jumlah nol.
- `php artisan test --compact --filter=ManagementReportTest`: 10 passed,
  267 assertions, 3.390 detik. Regresi mencakup semua toko, satu toko pada order
  gabungan, kategori, kombinasi toko/kategori, hasil kosong serta cetak/PDF/Excel.
- Pint dijalankan pada tiga file PHP berubah. CI awal sempat berhenti pada Pint
  ketika file test/source masih dalam iterasi; format diperbaiki. Run berikutnya
  menemukan dua error PHPStan pada inferensi findOrFail dengan filter bertipe mixed;
  query toko tunggal diubah ke where(id)->firstOrFail tanpa baseline/ignore baru,
  lalu CI diulang.
- `bun run check` lulus; `bun run build` lulus (2366 modul, 13.58 detik).
- QA Chrome di periode November 2026: Semua Toko = 3 toko, 7 PO · 8 PR,
  4 barang, total qty 39; PP = 1 toko, 1 PO · 1 PR, 1 barang, qty 2 dan
  distribusi PP 2. Header membungkus teks, tidak memakai truncate. Link PDF/cetak
  membawa store_id=2 saat PP dipilih; filter dikembalikan ke Semua Toko sesudah QA.
  Tidak ada error console. Tidak membuat/mengubah transaksi aplikasi.
- PDF/cetak memakai builder dan template yang sama; test mengecek isi HTML cetak
  dan respons PDF. Layout PDF visual belum diverifikasi; tidak ada klaim persetujuan
  operator, migrasi/seeding, schema/dependensi baru, email nyata, deploy atau push.
- CI final `composer ci:check` lulus: TypeScript/Pint, PHPStan 0 error,
  198 feature test / 1797 assertions (23.002 detik), 19 frontend test /
  76 assertions, tanpa gagal/skip. Validator checkpoint reporting strict,
  42 tautan lokal/anchor dan `git diff --check` lulus.

## Katalog kartu laporan — 2026-11-27

- Katalog sembilan kartu membuka drawer data lebar; tabel tidak berada di halaman
  katalog. Filter dan aksi ekspor berada di drawer global dari dalam laporan.
  Helper description katalog/banner/footer dan empty-state tambahan dihapus.
- QA Chrome memverifikasi filter PP, perpindahan tipe, snapshot tanpa tanggal,
  URL ekspor, buka/tutup data dan rentang salah lalu koreksi. GET awal meremount
  state saat gagal; state dipertahankan dan guard rentang tanggal ditambahkan.
  Error kolom tetap terlihat tanpa menutup drawer; submit valid menutup filter.
- Katalog responsif diperiksa pada 390x844; tidak ada overflow horizontal dan
  override direset. Tidak ada error console, penyimpanan transaksi atau perubahan
  backend/PDF. QA seluruh sembilan tipe dan download ekspor tidak diulang.
- `bun run check` lulus; `bun run test:frontend` 19 passed / 76 assertions,
  0 failed. CI backend tidak diulang untuk perubahan frontend ini.
- `bun run build` final lulus: 2366 modul, 16.06 detik; validator checkpoint strict dan `git diff --check` lulus.

## Drawer laporan compact — 2026-11-27

- Katalog kartu tetap di halaman. Filter inline, Reset/Terapkan dan tombol
  Cetak/PDF/Excel langsung di drawer laporan; drawer bertingkat untuk filter/aksi
  dihapus. Lebar desktop 80vw dengan maksimum 896px; mobile lebar penuh.
- Padding ringkasan/tabel/pengesahan dan header/footer dirapatkan. Label, error
  tanggal serta indikator snapshot tetap. Query view=report mempertahankan
  pembukaan drawer sesudah GET filter/reset/refresh; tidak mengubah backend laporan.
- QA Chrome 1280px: drawer terukur 896px, satu drawer aktif; filter PP menampilkan
  PP 2 tanpa kembali ke katalog; rentang terbalik menampilkan error kolom; reset
  dapat diklik setelah error. Tidak submit data aplikasi, tidak ada error console.
- TypeScript dan test frontend diperiksa; build final dicatat setelah selesai.
  CI backend/PDF visual tidak diulang untuk perubahan presentasi ini.
- Verifikasi final: TypeScript lulus; 19 test frontend / 76 assertions lulus; build 2366 modul / 15.03 detik. Checkpoint strict, 42 tautan lokal dan git diff --check lulus.

## Struktur komponen Benson — 2026-11-27

- Primitive tabel bersama menggantikan tag tabel berulang tanpa mengubah props,
  class atau alur form. Komponen laporan dipindah ke features/reports; entry Inertia
  tetap pages/central/reports. Tidak ada alias path lama atau dependensi baru.
- TypeScript lulus; 19 test frontend lama lulus / 76 assertions. Test baru primitive
  dan state tabel: 2 passed / 12 assertions; mencakup escaping, colspan, prioritas
  loading/error/kosong dan semantik th. Review diff struktur selesai.

## Pagination laporan dan test frontend — 2026-11-27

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

- Jalankan unit test frontend: `bun run test:frontend`; pemeriksaan tipe: `bun run check`.
  Suite baru `tests/Frontend/pagination.test.tsx` dan `table.test.tsx` melengkapi
  test tanggal DD/MM/YYYY, field/form/detail drawer dan validasi PR yang sudah ada.
  Cakupan frontend belum menyeluruh untuk setiap form CRUD.

- Gate final `composer ci:check` lulus: 199 feature test / 1823 assertions,
  26 frontend test / 109 assertions; TypeScript/Pint lulus, PHPStan 0 error.
  Percobaan pertama gagal format test baru; Pint memperbaikinya sebelum CI ulang.
  `bun run build` lulus (2371 modul, 16.25 detik). Checkpoint strict, 25 tautan
  lokal/anchor dan git diff --check lulus; diff struktur/pagination/test ditinjau.

## Audit UI lintas menu — 2026-11-27

- Audit drawer global: detail PR yang dibuka dari Bank Permintaan sekarang
  mengenali URL bank pusat/toko sebagai asal yang sah dan kembali beserta query.
  Sebelumnya pencocokan hanya daftar PR sehingga konteks bank hilang. Test regresi
  awal gagal, lalu 2 test navigasi / 8 assertions lulus; asal lintas portal/URL luar
  tetap ditolak. Perubahan hanya pencocokan latar/tujuan tutup, tanpa rute baru.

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

## Penutupan audit UI — 2026-11-29

- [Matriks cakupan dan temuan](ui-audit.md) membedakan source/unit/feature test dari
  operasi browser yang benar-benar dijalankan. Tidak ada submit transaksi lokal.
- Percobaan CI pertama berhenti pada inferensi generic collect ringkasan Excel;
  ekstraksi diganti array_column. TypeScript kemudian menemukan error value unknown
  pada form pembatalan; nilai ditampilkan sebagai string. Keduanya diperbaiki tanpa
  suppression atau pelemahan pemeriksaan. Hasil gate ulang dicatat setelah selesai.

- Gate akhir audit lulus: composer ci:check mencakup 203 feature test /
  2683 assertions, 48 frontend test / 188 assertions, TypeScript/Pint lulus dan
  PHPStan 0 error. bun run build lulus (2373 modul, 16.47 detik). Tidak ada test
  gagal/skip pada run akhir. Empat checkpoint strict dan git diff --check lulus.


## Audit Lighthouse laporan — 2026-11-29

- Sumber awal adalah hasil Lighthouse pengguna tanggal 27 November: performance 53,
  accessibility 97, best practices 100, SEO 91; FCP 5,7 s, LCP 10,6 s, TBT 130 ms,
  CLS 0, payload 12.670 KiB dan estimasi minify 8.392 KiB. Tidak ada trace/JSON
  Lighthouse terlampir untuk mengidentifikasi node kontras atau forced reflow.
- public/hot menunjuk https://purchasing-tulola.test:5174. Inertia sudah lazy-load
  halaman; tidak diperlukan penggantian resolver. Bundle production laporan sendiri
  sekitar 19,3 KB, tetapi closure JS awal bersama dependensi 636.944 byte / 27 file.
  Jangan menyebut ukuran chunk halaman sebagai seluruh transfer halaman.
- Hapus font Instrument Sans yang tidak dipakai (CSS memakai Inter/system fallback).
  Baseline font menghasilkan enam berkas WOFF/WOFF2; build akhir tidak menghasilkan
  font tersebut. Batasi pemindaian Tailwind pada resources/js, resources/views dan
  pagination Laravel: CSS 140,48 KB menjadi 140,27 KB; penghematan kecil, bukan
  penyelesaian seluruh audit unused CSS. Meta description ditambahkan pada shell.
- Primary biru tema gelap dengan teks putih dihitung sekitar 3,74:1 pada sRGB.
  Foreground gelap dipakai untuk primary dan sidebar-primary. Ini perbaikan token
  yang terukur, belum bukti node Lighthouse pengguna sama atau semua kontras lulus.
- Build production lokal diaktifkan: marker public/hot dipindah ke backup TEMP
  purchasing-tulola-vite-hot-*.txt; tidak mematikan proses lain. Untuk kembali HMR,
  restart bun run dev; untuk mengukur ulang, hentikan dev server, jalankan bun run
  build dan pastikan public/hot tidak ada. Tidak mengubah APP_ENV/APP_DEBUG/database.
- HTTP /login di luar sandbox: 200, /build/assets/ hadir, @vite/client tidak ada,
  meta description hadir. Percobaan sandbox gagal resolve domain Herd .test.
- Build akhir lulus, 2373 modul / 9,86 detik. Ukuran gzip dihitung lokal (JS 205.365
  byte, CSS 21.433 byte), bukan bukti server mengirim Content-Encoding gzip.
- Browser memakai sesi PIC toko dan laporan pusat mengembalikan 403. Tidak melewati
  otorisasi atau mengubah role. QA visual pusat, profil LCP/reflow/animasi dan skor
  Lighthouse sesudah perubahan belum dilakukan. Dataset laporan tetap dikirim penuh;
  audit query/pagination server untuk volume produksi memerlukan profil data aktual.
- Pengukuran ulang: buka incognito tanpa extension, login sebagai pusat, buka URL
  laporan dengan filter November yang sama, pastikan tidak ada @vite/client atau
  port 5174 pada Network. Jalankan Lighthouse desktop dengan throttle yang sama
  tiga kali dan catat median FCP/LCP/TBT/CLS serta resource/TTFB. Simpan JSON/trace
  untuk tindak lanjut node kontras, LCP dan forced reflow. Jangan menghapus IndexedDB
  sesi pengguna hanya untuk menaikkan skor.
- Rujukan: [build production Vite](https://vite.dev/guide/build) dan
  [pengaruh konfigurasi browser development](https://vite.dev/guide/performance).
- Gate final menggunakan skill code-quality: composer ci:check lulus di luar sandbox,
  TypeScript/Pint lulus, PHPStan 0 error, 48 frontend test / 188 assertions dan
  203 backend test / 2683 assertions (24,35 detik). Percobaan sandbox berhenti
  karena phpstan.neon tidak dapat dibaca; tidak melonggarkan konfigurasi.
- Validator checkpoint platform/reporting strict, 31 tautan lokal/anchor dan
  git diff --check lulus. Diff source final ditinjau. Tidak menambahkan dependensi,
  schema, seeding, mutasi transaksi, commit/push atau deployment eksternal.


## Drawer PR timeline, stok dan order — 2026-11-29

Perubahan mengikuti instruksi pengguna: satu barang reguler dengan stok tersedia
pusat kurang dari total diminta memblokir approval seluruh PR. Pemeriksaan tidak
bisa dilewati dengan menurunkan jumlah kirim; UI disabled/onBefore dan transaksi
server memakai aturan sama. Cadangan PR sendiri dikecualikan, cadangan lain tetap
dihitung; pusat/saldo hilang berarti nol. Permintaan khusus tidak memiliki saldo
reguler dan tetap dapat dikirim/masuk bank sesuai alur yang ada.

Riwayat drawer pusat menjadi timeline kronologis. Footer Lihat Order mengambil
order langsung dan order melalui alokasi, tanpa duplikat serta sesuai policy baca.
Tidak mengasumsikan satu PR hanya memiliki satu order.

QA Chrome dengan sesi pusat: timeline #18 diperiksa secara visual; mode review
berfungsi dan dibatalkan tanpa submit. PR #17 memperlihatkan Lihat Order yang
membuka drawer order #9; tab dikembalikan ke PR #18. Stok #18 masih cukup di pusat,
sehingga tidak direkayasa menjadi kurang. QA visual warning/disabled saat stok
kurang belum dilakukan pada database aplikasi. Tidak ada approval, perubahan stok,
migrasi, seeding, commit/push atau deployment pada tugas ini.

Regresi baru `PurchaseRequestProcessingTest` memeriksa stok live, penolakan
approval dikurangi saat stok kurang (termasuk super admin), rollback tanpa order/
audit sukses, dan order langsung/alokasi tanpa duplikat atau order lain. Fixture
approval dan pembatalan order kini menyediakan saldo pusat yang diperlukan.

Percobaan awal test pada sandbox gagal mengakses vendor/autoload.php; formatter
juga ditolak akses tulis. Pemeriksaan PHP dijalankan ulang dengan akses di luar
sandbox. Gate awal menemukan satu nullsafe PHPStan dan line ending Pint; keduanya
diperbaiki. Test terarah awal 29/30 lulus, satu fixture pembatalan tanpa pusat
sudah diperbaiki. Run penuh berikutnya menemukan satu fixture BankRequestTest
yang juga belum menyediakan pusat/saldo; fixture itu dilengkapi. Hasil final di
bawah menggantikan run awal tersebut.

- `bun run build`: lulus, 2373 modul, 11.08 detik.
- QA browser: timeline dan navigasi Lihat Order lulus; state stok kurang belum
  diverifikasi visual dan concurrency MySQL belum diuji.

- Final `composer ci:check`: exit 0; 207 feature test / 2720 assertions,
  48 frontend test / 188 assertions, seluruhnya lulus tanpa gagal/skip;
  TypeScript/Pint lulus, PHPStan 0 error. Test memakai SQLite in-memory.
- `validate_checkpoint.py --strict`: checkpoint purchasing dan inventory lulus
  (6/6 bagian); 34 tautan lokal pada empat dokumen terkait lulus, termasuk anchor.
  `git diff --check` lulus; diff perubahan tugas direview dengan mempertahankan
  perubahan pengguna yang sudah ada.


## Audit lanjutan Lighthouse PR — 2026-11-29

Pengguna mengirim hasil /central/requests/18 pukul 09.57 WIB: performance 52,
accessibility 96, best practices/SEO 100; FCP 6 s, LCP 10 s, payload 12.718 KiB.
Trace memuat /@vite/client, React development, source .tsx dan rantai Herd Studio
sekitar 2 MB. public/hot sudah muncul kembali. Aktivasi production dengan memindah
marker pada audit sebelumnya hanya sementara; jangan menjadikannya prosedur tetap.

- Config baru config/frontend.php membaca VITE_USE_BUILD (default false).
  AppServiceProvider memakai hot path storage/framework/vite-build-only.hot ketika
  true. Path ini sengaja tidak pernah dibuat; Vite tetap memakai public/hot.
  Dengan demikian proses Vite dapat restart tanpa memindahkan aplikasi ke aset dev.
- VITE_USE_BUILD=true diaktifkan pada .env lokal tanpa menyalin nilai lingkungan
  lain ke dokumentasi. php artisan config:clear dijalankan. Tidak mengubah APP_ENV,
  APP_DEBUG, otorisasi atau database. Build harus diperbarui setelah edit frontend.
- Kembali ke HMR: ubah VITE_USE_BUILD=false, jalankan php artisan config:clear,
  lalu bun run dev. Untuk production lokal: bun run build, VITE_USE_BUILD=true,
  php artisan config:clear. Config cache deployment tetap mengikuti proses deploy.
- FrontendAssetModeTest memakai public path/manifest/hot fixture di direktori TEMP
  unik. Dua test / 7 assertions lulus: manifest tetap dipakai setelah hot ditulis
  ulang dan React refresh kosong; default false tetap memuat client dev.
  Test pertama sempat gagal karena fixture manifest tidak memiliki src; diperbaiki.
  Percobaan sandbox gagal membaca vendor/autoload.php; run di luar sandbox lulus.
- Browser audit pusat terpisah berhasil membuka PR dan menunjukkan script app dan
  show serta stylesheet /build/assets/. Tidak ada @vite/client di script DOM.
  Loader Herd Studio tetap disisipkan oleh lingkungan, di luar source aplikasi.
- Loader lokal /herd-studio/loader.js secara eksplisit berhenti bila query
  herd=preview, sebelum import herd-ai.js. QA pada
  https://purchasing-tulola.test/central/requests/18?herd=preview berhasil membuka
  drawer dan tidak menampilkan widget/badge. Gunakan URL ini untuk audit aplikasi
  tanpa widget development. URL normal tetap dapat memuat Herd Studio; pengaturan
  global Herd tidak diubah. Jangan menambahkan redirect preview ke alur produk.
- Lighthouse ulang belum dilakukan. Pengukuran 52 milik pengguna masih baseline
  development, bukan skor sesudah mode build persisten ini. LCP/TBT/kontras dan
  median tiga run bersih tetap perlu JSON/trace baru. Tidak menghapus IndexedDB.
- Rujukan API: [Vite useHotFile Laravel](https://api.laravel.com/docs/master/Illuminate/Support/Facades/Vite.html).
- Gate akhir composer ci:check di luar sandbox lulus: 207 feature test /
  2720 assertions (25,273 detik), 48 frontend / 188 assertions, TypeScript/Pint
  lulus, PHPStan 0 error. bun run build lulus, 2373 modul / 10,06 detik.
- HTTP akhir /login?herd=preview: 200; public/hot tetap ada, /build/assets/ hadir,
  @vite/client, @react-refresh dan entry source /resources/js/ tidak ada. Ini
  membuktikan hot marker yang hidup tidak lagi mengubah mode audit.
- Validator checkpoint platform strict dan git diff --check lulus; tautan lokal
  diperiksa dan diff provider/config/test ditinjau. Tidak ada commit/push/deploy.


## Footer drawer order — 2026-11-29

`resources/js/pages/central/orders/show.tsx` memakai label Edit, Batalkan dan
Kirim dalam grup kanan footer, dengan Tutup di kiri. Cetak Lembar Order dan Unduh
PDF kini menu Dokumen di bagian atas body; tautan, target tab baru dan rel tetap.
Mode edit menampilkan Batal Edit/Simpan Perubahan. `PageDrawer` menambahkan
footerClassName opsional untuk kebutuhan ini; perilaku default drawer lain tetap.
Tidak ada perubahan kontrak backend, policy, status, schema atau dependensi.

QA Chrome order #10 pada desktop, 375x812 dan 320x740: footer empat tombol muat,
Tutup kiri dan grup kanan; ukuran footer 319 px sama dengan scrollWidth pada
viewport 320 px. Mode edit boleh membungkus baris pada mobile sempit agar label
Simpan Perubahan terbaca. Dropdown Dokumen dibuka dengan ArrowDown, fokus awal
ke Cetak Lembar Order, Escape menutup. Edit/Batal Edit, konfirmasi Kirim/Batal dan
Batalkan/Kembali diperiksa tanpa submit. Override viewport dikembalikan ke normal.
Tidak mengirim/membatalkan order, menyimpan edit, menjalankan cetak/PDF nyata,
migrasi, seeding, commit/push atau deploy. QA dokumen hasil unduh tidak diulang.

- `composer ci:check`: exit 0; 207 feature test / 2720 assertions, 48 frontend
  test / 188 assertions lulus tanpa gagal/skip; TypeScript/Pint lulus,
  PHPStan 0 error. Database feature test SQLite in-memory.
- `bun run build`: exit 0, 2373 modul, 11.39 detik.
- Review source/diff memastikan gate canUpdate/canCancel/canPlace, handler,
  form edit-order dan konfirmasi dipertahankan; perubahan pengguna tetap utuh.


## Footer drawer global — 2026-11-29

Audit source mencakup seluruh DrawerFooter di master item/kategori/satuan,
supplier, toko/PIC, pengguna, inventory, bank permintaan, PR, order, penerimaan,
preview gambar dan detail tabel. Kontrol pertama ditampilkan kiri; aksi selanjutnya
berada di grup kanan, dapat membungkus pada mobile. Label penutup Batal/Kembali
menjadi Tutup dengan handler yang sama. Batal Edit/Review/Penerimaan tetap berarti
keluar dari mode tersebut. Label PR utama diringkas; payload/form/status/policy
backend tidak diubah. Tombol form dan anchor dokumen tetap mempertahankan tujuan.
DocumentActions dipakai order dan laporan untuk Cetak, Unduh PDF serta Excel
opsional di bagian atas body. Ekspor di luar drawer tidak termasuk perubahan ini.

QA Chrome: order #10, kategori, tambah/detail barang dan tambah stok kolektif pada
320 px; tambah supplier/pengguna/toko pada 375 px. Footer yang diukur memiliki
scrollWidth sama dengan clientWidth (319 atau 375 px), tanpa overflow horizontal.
Tombol panjang boleh turun baris agar terbaca. Laporan rekap pada 320 px membuka
Dokumen melalui ArrowDown dengan opsi Cetak/PDF/Excel. Viewport direset setelah QA.
Cetak/unduh, simpan master/stok dan pengiriman undangan tidak dijalankan. Seluruh
varian hapus/detail/konfirmasi dan browser portal toko/penerimaan belum diuji ulang;
coverage source melalui primitive bersama dan gate otomatis tidak berarti QA penuh.

**Insiden data aplikasi:** implementasi awal meratakan Fragment React pada footer.
Klik Review PR demo #2 kemudian memakai ulang node tombol sebagai submit sebelum
aksi default browser, sehingga PR diproses dan draft order #11 terbentuk. Kejadian
ini tidak diotorisasi sebagai transaksi dan telah dilaporkan kepada pengguna.
Perbaikan menghapus flatten dan mempertahankan Fragment asli lewat Children.toArray;
regresi memastikan Review dan kelompok konfirmasi berbeda tipe elemen sehingga
node klik tidak menjadi submit. Empat test footer lulus. Tidak ada pembatalan,
reopening, koreksi stok atau perubahan database manual untuk memulihkan insiden.
Auto-review menolak uji ulang klik Review setelah fix karena risiko transaksi;
penolakan tidak dilewati. Pemulihan data dan QA Review pada data aplikasi menunggu
arahan/otorisasi pemilik; status fix bukan klaim verifikasi browser Review sesudahnya.

- `bun test tests/Frontend/drawer-footer.test.tsx`: 4 pass / 11 assertions.
- Final `composer ci:check`: exit 0; TypeScript/Pint lulus, PHPStan 0 error;
  207 feature test / 2720 assertions, 52 frontend test / 199 assertions lulus,
  tanpa gagal/skip. Feature test memakai SQLite in-memory.
- `bun run build`: exit 0, 2374 modul / 7.83 detik.
- Tidak ada schema/dependensi baru, migrasi, seeding, commit/push atau deployment.


## Modal konfirmasi global — 2026-11-29

`components/common/confirmation-modal.tsx` menyatukan Root/Content/Header/Body/
Footer dan prompt submit. Provider dipasang pada app untuk native confirm yang
sebelumnya tersebar. Konfirmasi tidak memakai Drawer; drawer pengelolaan kategori
kembali muncul saat hapus kategori dibatalkan. Form, payload, handler, disabled,
error dan policy server tetap. Pending mencegah dismiss/klik luar/Escape dan
menonaktifkan kedua tombol. Body dapat scroll dalam batas tinggi viewport.

Cakupan: kirim/batal order, setujui/tolak PR, Ajukan PR dari daftar/detail/form,
konfirmasi penerimaan, hapus item/kategori/pengguna/akun/passkey, lepas penugasan
PIC dan nonaktifkan 2FA. Setup 2FA adalah form pengaturan yang tetap pada komponen
modal setup yang sudah ada; bukan dialog konfirmasi transaksi. Tidak ada native
`confirm()` tersisa pada source TSX. Label dismiss konfirmasi lama Tutup tetap
menutup modal; prompt baru memakai Kembali. Detail/create/edit tetap drawer.

Helper yang dihapus: instruksi klik tombol pada empty state master, penjelasan
berulang penugasan PIC, referensi sampel, deskripsi bank, alarm/standar stok,
subjudul pengaturan dan petunjuk spam berulang. Foto sampel diringkas menjadi
format serta batas 5 MB. Label, validasi, status kosong, data stok, informasi
keamanan/verifikasi dan konsekuensi hapus/kirim/penerimaan dipertahankan.

QA browser Chrome:
- Kirim order #10: modal tengah mobile 375 px, lebar 342 px, x=16, tinggi 231 px.
- PR demo #3: Review tidak submit, Setujui membuka modal, Kembali tidak mengubah
  Diajukan. Modal setujui/tolak pada 320x740 muat. Alasan penolakan kosong memunculkan
  validasi required dan tidak mengirim. Batal Review kembali ke detail.
- Konfirmasi persetujuan lokal diizinkan pemilik: PR #3 disetujui 2 pcs, draft
  order #12 (ORD/2026/11/0011) tercipta; pending menampilkan Memproses dan disable
  kedua tombol, sukses menutup modal, Lihat Order membuka #12. Kirim order #12
  dibuka lalu ditutup, tidak dikirim. Tidak ada penerimaan/mutasi stok lewat QA ini.
- Hapus kategori ATK: modal 287 px (x=16 pada 320 px) tanpa overflow; Tutup kembali
  ke drawer kategori. Tidak menghapus. Hapus pengguna Demo PIC B memakai modal
  provider, Kembali tidak menghapus. Batal order #11 menampilkan konsekuensi
  pelepasan cadangan pada modal desktop; tidak dikonfirmasi.
- Browser sempat kehilangan debugger; tab QA baru dibuat dan pengujian dilanjutkan.
  Override viewport dikembalikan ke default. Order #12 ditinggalkan untuk review.

Batas QA: submit Ajukan multipart/penerimaan oleh sesi PIC, error server pada modal,
hapus akun/passkey dan 2FA belum diuji browser. Security setting tidak dimutasi;
tidak menghapus master/akun, melepas PIC, mengirim order/email atau menjalankan
migrasi/seeding. Pemilik mengizinkan proses data lokal; PR #2/order #11 tidak perlu
dipulihkan. Pengujian Review lama yang ditolak auto-review kini diizinkan dan lulus.

- Test terarah modal+footer: 7 passed / 18 assertions. Tiga test modal memeriksa
  busy guard, cancel/submit disabled dan asosiasi form serta idle state.
- Final `composer ci:check`: exit 0; 207 feature / 2720 assertions, 55 frontend /
  206 assertions, tanpa gagal/skip; TypeScript/Pint lulus dan PHPStan 0 error.
  Test database SQLite in-memory, bukan bukti concurrency MySQL.
- Build dalam sandbox gagal karena php tidak ada di PATH. `bun run build` di luar
  sandbox lulus: 2375 modul, 7.59 detik. Gate CI juga dijalankan di luar sandbox.
- Tidak ada schema/dependensi baru, commit/push atau deployment.


## Menu aktif drawer — 2026-11-29

Penyebab: `CollapsibleNavGroup` memakai isCurrentUrl sehingga /central/orders/2
berbeda dari /central/orders. Sidebar kini memakai isCurrentOrParentUrl. Helper
`lib/navigation.ts` menormalkan pathname/query/hash/trailing slash dan membandingkan
batas segmen, sehingga /central/orders-old tidak salah mengaktifkan Order Internal.
Dashboard tetap exact match. Grup dibuka saat route aktif berubah; menu aktif
menyediakan aria-current=page. Tidak mengubah otorisasi atau navigasi tujuan.

Test terarah `bun test tests/Frontend/navigation.test.ts`: 2 pass / 13 assertions,
mencakup detail PR/order, create/edit PR toko, penerimaan, query, absolute URL,
trailing slash, portal berbeda dan prefix mirip. QA Chrome pada URL yang dilaporkan
/central/orders/2 menunjukkan highlight Order Internal dengan data-active=true;
berpindah ke /central/requests/18 mengaktifkan Permintaan (PR). Screenshot order
terverifikasi dan tab dikembalikan ke order #2. QA portal toko tidak diulang di
browser; matcher diuji otomatis. Tidak ada perubahan data aplikasi/deploy/push.

- `bun run build`: exit 0, 2376 modul, 9.59 detik.
- `composer ci:check`: exit 0; 207 feature / 2720 assertions dan 57 frontend /
  219 assertions lulus tanpa gagal/skip, TypeScript/Pint lulus, PHPStan 0 error.
  Feature test memakai SQLite in-memory. Review diff mempertahankan perubahan
  pengguna; checkpoint strict dan git diff --check lulus.


## Timeline riwayat operasional — 2026-11-29

Riwayat PR pusat/toko, detail order pusat, penerimaan toko, dashboard penerimaan,
mutasi inventory dan daftar riwayat PR pada drawer toko memakai pola garis/titik
kronologis. Timeline/TimelineCard menyatukan ol/li, time/dateTime, aktor, nomor
dokumen, catatan, empty state dan wrap mobile. Laporan tabular untuk rekap/ekspor
tetap tabel karena merupakan dataset laporan, bukan kartu audit lifecycle.

`PurchasingTimeline` mengambil histori status PR, timestamp pembuatan order,
activity_logs untuk update/kirim/batal/parsial/selesai, serta receipt CONFIRMED
beserta jumlah diterima. PR sumber ditemukan lewat FK langsung dan alokasi, tanpa
mengasumsikan satu PR hanya satu order. PR detail hanya memuat histori PR itu;
order detail memuat semua PR sumber. Tidak membuat migration, menulis histori baru,
atau memperkirakan waktu transisi yang tidak tercatat pada data historis. Status
terkini tetap pada badge/stepper. Receipt menggunakan created_at (waktu pencatatan)
pada audit; detail receipt tetap memperlihatkan received_at (tanggal penerimaan).
Urutan waktu sama memakai tahap workflow lalu ID natural; timestamp API ISO.

Portal toko membatasi PR/receipt ke store_id terpilih atau milik PR; transisi status
order konsolidasi boleh terlihat sebagai status order tetapi pelaku penerimaan
global tidak diekspos karena dapat berasal dari toko lain. Query menggunakan gate
endpoint detail yang ada; payload internal old_values/new_values tidak diekspos.

QA Chrome: order #12 menunjukkan empat event PR draft/diajukan/disetujui dan draft
order. Screenshot mobile 375x812 menampilkan garis/titik, nomor dokumen, aktor dan
waktu tanpa overflow (timeline width=scrollWidth 261 px). Tab inventory history
memuat 20 event halaman aktif (width=scrollWidth 278 px), dan Detail Transaksi
membuka drawer saldo sebelum/perubahan/akhir. Override viewport direset. Tidak
menjalankan approval, pengiriman, pembatalan, penerimaan, mutasi stok, seeding,
migrasi, email nyata, commit/push atau deployment pada tugas timeline.

Batas QA: browser PIC, riwayat receipt lengkap/parsial dan dashboard toko belum
diperiksa ulang; dibuktikan pada source dan feature test lifecycle/scope. Timeline
hanya menampilkan catatan yang tersedia; data lama tanpa log tidak diberi event
transisi buatan. Uji concurrency MySQL tidak relevan dengan perubahan baca ini.

- Test awal endpoint terkait: 26 pass / 268 assertions.
- Test baru PurchasingTimelineTest: multi-PR via alokasi, lifecycle lengkap,
  kebocoran antar toko, waktu berdetik sama dan tidak mengarang transisi hilang.
- Frontend timeline.test.tsx: dua test semantic event, actor/document/notes,
  escaping isi pengguna dan empty state.
- `bun run build`: exit 0, 2377 modul, 7.30 detik.

- Run tambahan pertama gagal 1/210 pada fixture waktu: created_at histori PR
  tidak tersimpan lewat mass assignment sehingga tetap memakai waktu saat ini.
  Fixture kini memakai forceFill timestamp eksplisit; test terarah 3 pass /
  31 assertions memastikan PR mendahului order dan tie detik tersusun benar.
- Final `composer ci:check`: exit 0; 210 feature / 2751 assertions dan 59 frontend /
  229 assertions lulus tanpa gagal/skip. TypeScript/Pint lulus, PHPStan 0 error.
  Checkpoint platform/purchasing/inventory strict lulus, 62 tautan lokal/anchor
  lulus dan git diff --check lulus. Source/diff tugas direview; perubahan awal
  pengguna dipertahankan.


## Filter date range — 2026-11-29

DateRangePicker bersama menggantikan pasangan tanggal filter pada PR/order/bank
pusat, PR/bank/penerimaan toko, riwayat inventory dan laporan. Tanggal tunggal
untuk kebutuhan PR/target order/penerimaan tetap memakai input tanggal tunggal.
Tidak ada dependency, schema, route, backend, atau aturan bisnis baru.

Satu trigger menampilkan DD/MM/YYYY – DD/MM/YYYY. Kalender memilih awal dan akhir,
mengurutkan pemilihan terbalik, mendukung hari yang sama dan lintas bulan; draft
hanya dikomit setelah Pilih Rentang. Hapus membersihkan keduanya, Escape/klik luar
menutup tanpa mengubah nilai komit. Navigasi tombol panah antar hari dan bulan
tersedia. Popover dibatasi viewport dan scroll vertikal pada layar pendek.
Form tetap mengirim dua hidden fields date_from/date_to ISO; disabled tidak
mengirim keduanya. Laporan terkontrol mempertahankan validasi terbalik dan snapshot
tanpa tanggal; handler FormData inventory tetap mengambil parameter yang sama.
Grid toolbar disesuaikan untuk satu kolom rentang berlebar 240 px di desktop.

QA Chrome PR pusat: memilih 20 lalu 5 November 2026, Pilih Rentang dan Filter
menghasilkan date_from=2026-11-05&date_to=2026-11-20; ringkasan 05/11–20/11 benar.
Mobile 320x740: kalender width=scrollWidth 295 px, x=12, highlight rentang terlihat.
Hapus diuji menutup kalender. Laporan: rentang 1–10 November diterapkan, URL
laporan serta tautan menu PDF memakai tanggal ISO yang sama. Tidak menjalankan
unduh atau mutasi data aplikasi. Viewport direset; browser PIC dan setiap halaman
filter tidak diuji ulang secara manual, memakai komponen/source dan test bersama.

- Test terarah date-range+request-form: 25 pass / 113 assertions.
- Empat test baru mencakup urutan balik, satu hari/rentang baru, tanggal tak valid,
  leap year, timezone lokal, satu trigger dengan dua hidden ISO serta disabled.
- composer ci:check exit 0: 210 feature / 2751 assertions, 63 frontend / 245
  assertions lulus tanpa gagal/skip; TypeScript/Pint lulus, PHPStan 0 error.
  Feature test memakai SQLite in-memory.
- Setelah gate, hanya lebar grid/wrapper dan batas scroll popover dirapikan;
  TypeScript diulang dan build final dijalankan. Tidak mengubah perilaku backend.
- Tidak ada seeding, migrasi aplikasi, commit/push atau deployment.
- Final build exit 0: 2379 modul / 7.52 detik. Empat checkpoint strict dan
  git diff --check lulus; tautan lokal/anchor diverifikasi. Review diff memastikan
  tidak ada pasangan filter Dari/Sampai lama yang tersisa pada source TSX.


## Template PDF bersama — 2026-11-29

- Laporan manajemen (sembilan jenis), inventory dan order mewarisi layout/header/
  footer/context di `resources/views/pdf/`. `PdfDocument` menyatukan render
  Dompdf dan nomor X/Y. Deskripsi pengantar dihapus; periode/filter/catatan tetap.
- KPI/filter inventory, standar nol, metadata kategori/status serta seluruh sumber
  toko/PR order diselaraskan. Order pendek kini satu halaman; footer tidak lagi
  mengklaim maksimum dua lembar.
- Regresi awal mereproduksi enam kegagalan; suite terarah setelah perbaikan lulus
  28 test / 1225 assertions sebelum tambahan assertion sembilan jenis laporan.
- Gate akhir `composer ci:check` exit 0: 214 feature / 2817 assertions, 63 frontend /
  245 assertions, tanpa gagal/skip; TypeScript/Pint lulus dan PHPStan 0 error.
  `bun run build` exit 0: 2379 modul / 7,47 detik.
- Probe final SQLite in-memory 1 test / 11 assertions lulus; 17 PDF diperiksa
  pypdf untuk header/footer/nomor tiap halaman. Poppler PNG diperiksa untuk sembilan
  laporan, kosong, nama panjang dan banyak halaman. Detail [hasil audit PDF](pdf-audit.md).
- CI sempat berhenti karena probe sementara terindeks Pint, kontrak tipe baru dan
  alignment PHPDoc; perbaikan selesai tanpa ignore/baseline. Validator checkpoint
  strict, tautan lokal dan diff whitespace lulus. Artefak fixture dibersihkan.
- Tidak ada migrasi/seeding database aplikasi, dependensi/schema baru, deploy,
  pengiriman email, QA operator atau cetak printer nyata pada tugas ini.


## Direktori Blade PDF — 2026-11-29

- Gate pemindahan final: composer ci:check exit 0; 214 feature / 2817 assertions,
  63 frontend / 245 assertions lulus tanpa gagal/skip, TypeScript/Pint lulus dan
  PHPStan 0 error. Build exit 0: 2379 modul / 9,26 detik.

- Seluruh template PDF/cetak dipusatkan ke `resources/views/pdf/`:
  layout/header/footer/context bersama, management, inventory-stock dan order.
  Semua endpoint PDF tetap dirender service `app/Services/PdfDocument.php`;
  endpoint cetak HTML berbagi view yang sama.
- Referensi controller/service, extends/include dan assertion view diperbarui.
  Pencarian source membuktikan Dompdf hanya diinisialisasi pada service bersama;
  namespace view lama tidak tersisa. Tidak ada perubahan layout/data.
- Test terarah 28 passed / 1261 assertions, exit 0. Build lulus: 2379 modul /
  9,26 detik. Tujuh file Blade beserta referensi internal, 70 tautan lokal,
  tiga checkpoint strict dan git diff --check lulus.
- Run CI pertama berhenti pada line ending PHP setelah penggantian referensi;
  Pint menormalkannya sebelum CI ulang. Tidak ada perubahan schema/dependensi,
  database aplikasi, deploy atau pengiriman email. Detail [hasil PDF](pdf-audit.md).


## Format Excel bersama — 2026-11-29

- `ExcelDocument` menyatukan logo/identitas, metadata periode/filter, header/footer,
  format integer/Rp, wrap/tinggi baris, lebar kolom terbatas, freeze/filter,
  ringkasan/pengesahan, A4 landscape, print area/titles dan Halaman X/Y.
- Action laporan, service inventory dan bank hanya memasok data. Inventory memakai
  total_value authoritative seperti PDF; total kosong nol tanpa circular reference.
  Ringkasan adalah snapshot numerik sistem. CSV, scope otorisasi dan filter tetap.
- Suite terarah empat file: 39 passed / 1460 assertions sebelum tambahan enam
  assertion bank. Awalnya satu test masih mengasumsikan header A4; diperbarui
  untuk memverifikasi dataset penuh berdasarkan lokasi tabel. PHPStan awal
  menemukan tujuh kontrak nullable/single-model bank; diperbaiki tanpa ignore.
- Gate akhir composer ci:check exit 0: 217 feature / 2883 assertions, 63 frontend /
  245 assertions lulus tanpa gagal/skip; TypeScript/Pint lulus dan PHPStan 0 error.
  bun run build exit 0: 2379 modul / 7,29 detik. Validator strict, tautan lokal dan
  git diff --check lulus; source/test/diff ditinjau.
- Probe preview SQLite in-memory 1 passed / 11 assertions. Empat belas fixture XLSX
  diimpor/render memakai runtime spreadsheet bawaan: sembilan laporan, inventory
  normal/kosong/nama panjang dan bank normal/kosong. XML header/footer, A4 landscape,
  fit-to-page, print area/titles dan lebar kolom lulus. Valuasi 1000 konsisten.
- Script/fixture/render berada di temp eksternal dan dibersihkan saat handoff.
  Tidak ada source skill, prompt atau benchmark ditambahkan ke root aplikasi.
  Tidak ada schema/dependensi, migrasi/seeding aplikasi, deploy atau email nyata.
  QA native Microsoft Excel/print preview dan cetak fisik belum dilakukan;
  terutama verifikasi keterbacaan 13 kolom saat dicetak. [Detail Excel](excel-audit.md).


## Koreksi identitas Tulola — 2026-11-29

- Atas koreksi pemilik, nama tampilan cukup Tulola/TULOLA pada header/title PDF,
  banner/header cetak Excel, CSV bank serta subjek/body/footer undangan email.
  Identitas badan usaha dipertahankan; placeholder email memakai contoh.com.
  Alamat akun operasional tidak diubah. Assertion test terkait disesuaikan.
- Gate koreksi nama: composer ci:check exit 0; 217 feature / 2883 assertions dan
  63 frontend / 245 assertions lulus, TypeScript/Pint lulus, PHPStan 0 error.
  Build lulus (2379 modul / 7,10 detik). Pencarian branding, validator strict,
  tautan lokal dan git diff --check lulus; tidak ada email nyata dikirim.
- Perubahan hanya teks; tidak menambah test kosmetik atau mengubah layout/data.
  Tidak ada migrasi/seeding aplikasi, deploy, commit/push atau email nyata.
