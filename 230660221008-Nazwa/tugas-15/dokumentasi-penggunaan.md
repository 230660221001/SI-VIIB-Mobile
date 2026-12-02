# Dokumentasi Penggunaan — RuangAdu

## 1. Ringkasan Aplikasi

| Bagian | Isi |
|:-------|:----|
| Nama aplikasi | **RuangAdu** (Aplikasi Pengaduan Kerusakan Fasilitas Kampus) |
| Masalah yang diselesaikan | Pelaporan kerusakan fasilitas kampus (ruang kelas, laboratorium, proyektor, pendingin ruangan, dan jaringan) yang sebelumnya disampaikan secara manual sehingga sulit dilacak status penanganannya dan sering tidak disertai bukti foto maupun lokasi spesifik. |
| Pengguna utama | Mahasiswa sebagai pelapor kerusakan fasilitas kampus, serta pengelola/petugas sarana prasarana kampus yang memantau dan memperbarui status penanganan tiket. |
| Fungsi utama | Menampilkan ringkasan statistik dan daftar pengaduan, menyaring laporan berdasarkan status (`Menunggu`, `Diproses`, `Selesai`), membuat laporan kerusakan baru dengan validasi form dan lampiran foto bukti, melihat detail pengaduan secara adaptif (1 kolom pada layar sempit dan 2 kolom pada layar lebar), memperbarui status penanganan, serta menghapus tiket pengaduan dengan dialog konfirmasi. |
| Versi yang didokumentasikan | `1.0.0-rc.1` |

## 2. Prasyarat

| Kebutuhan | Versi atau ketentuan | Cara memeriksa |
|:----------|:---------------------|:---------------|
| Flutter SDK | `>= 3.10.0` (channel `stable`) | `flutter --version` |
| Dart | `>= 3.0.0` | `dart --version` |
| Android SDK | Opsional (hanya diperlukan bila menguji pada emulator atau perangkat fisik Android) | `flutter doctor` |
| Emulator atau perangkat | Google Chrome (target web) atau perangkat/emulator Android | `flutter devices` |
| Akses API | Tidak memerlukan server backend eksternal aktif; aplikasi menggunakan lapisan `PengaduanRepository` dan `SecureSessionTokenStorage` yang terintegrasi secara lokal. | Menjalankan aplikasi dan memeriksa indikator sesi HTTPS aktif pada kartu ringkasan |
| Akun uji | Sesi mahasiswa simulasi otomatis dengan NIM `230660221008` dan email `nazwa@kampus.ac.id` | Memeriksa tombol status sesi (`Sesi Aktif` / `Login`) pada AppBar |

## 3. Cara Menjalankan

Jalankan perintah berikut secara berurutan pada terminal di environment bersih:

```bash
git clone [https://github.com/PBWFEND/SI-VIIB-Mobile.git](https://github.com/PBWFEND/SI-VIIB-Mobile.git)
cd SI-VIIB-Mobile
git checkout 230660221008
cd Tugas-14
flutter pub get
flutter analyze
flutter test
flutter run -d chrome