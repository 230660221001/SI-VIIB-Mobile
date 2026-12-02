# Catatan Pengujian — RuangAdu

## 1. Informasi Pengujian

| Bagian | Isi |
|:-------|:----|
| Nama aplikasi | **RuangAdu** (Aplikasi Pengaduan Kerusakan Fasilitas Kampus) |
| Versi atau commit yang diuji | `1.0.0-rc.1` (Branch `230660221008`) |
| Tanggal pengujian | `23 Desember 2026` |
| Target pengujian | Google Chrome (Web) dan `flutter test` (Widget & Integration Test) |
| Versi Flutter dan Dart | Flutter `3.x (stable)` / Dart `3.x` |

## 2. Test Case

| ID | Kebutuhan atau fitur | Prasyarat dan data uji | Langkah pengujian | Hasil yang diharapkan | Hasil aktual | Status |
|:---|:--------------------|:----------------------|:-----------------|:---------------------|:-------------|:------:|
| TC-01 | Menampilkan daftar pengaduan dan ringkasan statistik (`F-01`) | Aplikasi dijalankan pada Chrome dengan sesi aktif dan data awal tersedia di `PengaduanRepository` | 1. Jalankan `flutter run -d chrome`.<br>2. Amati kartu ringkasan status dan daftar tiket pada halaman utama. | Indikator sesi HTTPS aktif tampil, statistik `Total`, `Menunggu`, `Diproses`, dan `Selesai` sesuai jumlah data, dan daftar kartu pengaduan tampil tanpa overflow. | Kartu ringkasan, status sesi aktif, dan daftar tiket tampil lengkap sesuai data awal tanpa error tata letak. | Lulus |
| TC-02 | Menyaring daftar pengaduan berdasarkan status (`F-02`) | Halaman utama menampilkan minimal satu tiket pengaduan | 1. Ketuk chip filter **Menunggu**.<br>2. Ketuk chip filter **Selesai**.<br>3. Ketuk chip filter **Semua**. | Daftar tiket hanya menampilkan item dengan status terpilih; jika kosong, tampil pesan informasi dan tombol **Tampilkan Semua Status**. | Daftar tiket tersaring sesuai chip status yang dipilih dan kembali menampilkan seluruh tiket saat memilih **Semua**. | Lulus |
| TC-03 | Menambah laporan pengaduan baru dengan data valid (`F-03`, `F-04`) | Sesi pelapor dalam keadaan `Sesi Aktif` | 1. Tekan **Buat Laporan Kerusakan Baru**.<br>2. Isi Lokasi: `Lab Jaringan Lantai 3`, Tanggal: `2026-12-23`, Deskripsi: `Proyektor tidak menampilkan gambar dan kabel HDMI rusak`.<br>3. Tekan **Kirim Laporan Pengaduan**. | Form tervalidasi, halaman kembali ke daftar utama, tiket baru muncul di daftar, statistik bertambah, dan muncul `SnackBar` konfirmasi nomor tiket. | Tiket baru berhasil ditambahkan ke daftar utama, statistik `Total` dan `Menunggu` bertambah 1, dan `SnackBar` tampil. | Lulus |
| TC-04 | Kondisi gagal: Validasi form saat input wajib kosong atau terlalu singkat (`F-03`) | Halaman `HalamanFormPengaduan` terbuka | 1. Kosongkan kolom **Lokasi Ruangan / Fasilitas**.<br>2. Isi **Deskripsi Kerusakan** kurang dari 10 karakter (mis. `Rusak`).<br>3. Tekan **Kirim Laporan Pengaduan**. | Pengiriman dibatalkan dan pesan kesalahan validasi tampil pada kolom Lokasi serta kolom Deskripsi. | Form tidak terkirim dan pesan validasi muncul tepat di bawah kolom Lokasi dan Deskripsi. | Lulus |
| TC-05 | Kondisi gagal: Mengirim laporan saat sesi pelapor nonaktif / logout (`NF-02`) | Pengguna menekan tombol **Sesi Aktif** di AppBar hingga berubah menjadi **Login** (logout) | 1. Pastikan status AppBar adalah **Login**.<br>2. Buka form pengaduan, isi seluruh kolom dengan valid, lalu tekan **Kirim Laporan Pengaduan**. | Repository menolak penyimpanan dengan `OtorisasiSesiException` dan menampilkan pesan peringatan melalui `SnackBar`. | Laporan tidak tersimpan dan `SnackBar` peringatan otorisasi sesi tampil di layar. | Lulus |
| TC-06 | Kondisi gagal: Melampirkan foto melebihi batas ukuran `5 MB` (`F-04`) | Halaman `HalamanFormPengaduan` terbuka | 1. Tekan tombol **Lampirkan Foto Bukti**.<br>2. Pilih berkas gambar berukuran `> 5 MB` (atau berkas non-gambar). | Lampiran ditolak oleh `PengaduanValidator.validasiLampiranFoto` dan pesan kesalahan ukuran/format tampil di bawah tombol lampiran. | Pratinjau gambar tidak dimuat dan pesan kesalahan batas ukuran/format berkas tampil berwarna merah. | Lulus |
| TC-07 | Memperbarui status tiket dan menghapus tiket dengan konfirmasi (`F-05`, `F-06`, `F-07`) | Minimal terdapat satu tiket pada daftar pengaduan | 1. Ketuk salah satu tiket untuk membuka detail.<br>2. Tekan tombol status **Diproses**.<br>3. Tekan ikon **Hapus**, lalu pilih **Hapus** pada `AlertDialog`. | Status tiket berubah menjadi `Diproses` dengan `SnackBar`; saat dihapus, `AlertDialog` konfirmasi tampil dan tiket terhapus setelah dikonfirmasi. | Status tiket terbarui ke `Diproses` dan tiket terhapus dari daftar setelah konfirmasi pada dialog. | Lulus |
| TC-08 | Pengujian akses kamera/galeri native serta izin penyimpanan pada perangkat fisik Android (`F-04`, `NF-02`) | Perangkat fisik Android dengan USB Debugging aktif | 1. Jalankan `flutter run` pada perangkat fisik Android.<br>2. Uji penolakan izin galeri dan pemilihan foto dari penyimpanan perangkat. | Aplikasi meminta izin runtime dengan benar dan menangani penolakan izin tanpa force close. | Belum dijalankan karena pengujian difokuskan pada target Web Chrome dan `flutter test`. | Belum diuji |

## 3. Bukti Pengujian

| ID test case | Nama berkas bukti | Informasi yang dibuktikan |
|:-------------|:------------------|:--------------------------|
| TC-01 | `bukti-pengujian/01-halaman-utama.png` | Tampilan halaman utama **RuangAdu**, indikator sesi HTTPS aktif, kartu ringkasan statistik, dan daftar tiket pengaduan. |
| TC-02 | `bukti-pengujian/02-filter-status.png` | Hasil penyaringan daftar pengaduan menggunakan `ChoiceChip` berdasarkan status penanganan. |
| TC-03, TC-04, TC-06 | `bukti-pengujian/03-form-validasi.png` | Tampilan form pengaduan baru beserta pesan validasi input ketika field wajib kosong atau tidak memenuhi ketentuan. |
| TC-05 | `bukti-pengujian/04-sesi-nonaktif.png` | Tampilan `SnackBar` peringatan otorisasi ketika pengguna mencoba mengirim laporan dalam status sesi nonaktif (`Login`). |
| TC-07 | `bukti-pengujian/05-detail-dan-hapus.png` | Tampilan detail pengaduan, tombol pembaruan status, dan dialog konfirmasi `AlertDialog` sebelum penghapusan tiket. |
| Pemeriksaan Kode | `bukti-pengujian/06-analyze-test.png` | Keluaran terminal `flutter analyze` (`No issues found!`) dan `flutter test` (`All tests passed!`). |

## 4. Pemeriksaan Project

| Perintah atau pemeriksaan | Hasil aktual | Catatan |
|:--------------------------|:-------------|:--------|
| `flutter pub get` | Berhasil (`Got dependencies!`) | Seluruh dependency terpasang; terdapat catatan informasi paket versi lebih baru yang tidak memengaruhi build. |
| `flutter analyze` | Berhasil (`No issues found!`) | Setelah perbaikan tipe generik `State<...>` pada `lib/main.dart`, tidak ditemukan error maupun warning statis. |
| `flutter test` | Berhasil (`All tests passed!`) | Pengujian widget dan alur integrasi UI/UX pada `test/integrasi_uiux_test.dart` lulus seluruhnya. |
| Menjalankan alur utama (`flutter run -d chrome`) | Berhasil | Alur utama (melihat daftar, filter status, tambah laporan validasi, ubah status, dan hapus dengan konfirmasi) berjalan lancar di Chrome. |

## 5. Batasan Pengujian

- Pengujian runtime pada perangkat fisik Android atau emulator Android (`TC-08`) belum dilakukan karena lingkungan pengujian saat ini menggunakan target Web Chrome dan widget/integration test otomatis.
- Skenario kegagalan jaringan pada server REST API produksi secara langsung belum diuji karena `PengaduanRepository` masih menjalankan simulasi data di memori lokal.
- Pengujian pada platform iOS belum dilakukan karena keterbatasan perangkat keras macOS/Xcode.

## 6. Catatan

- Seluruh tangkapan layar pada folder `bukti-pengujian/` diambil menggunakan akun dan data simulasi pengujian (`NIM 230660221008`) tanpa memuat token rahasia maupun data pribadi sensitif.
- Test case `TC-08` yang berstatus **Belum diuji** telah dicatat ke dalam `tindak-lanjut.md` sebagai prioritas pengujian sebelum pengumpulan akhir UAS pada Pertemuan 16.