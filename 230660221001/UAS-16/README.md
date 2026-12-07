# UAS-16 — Project Akhir Individu: Sistem Penjualan Beras BSM

## Identitas
- **Nama:** Ghatan Zalfaa Kautsar
- **NIM:** 230660221001
- **Mata Kuliah:** Pemrograman Aplikasi Bergerak (PAB)

## Ringkasan Project
Aplikasi mobile "Pesanan Beras BSM" dirancang untuk membantu karyawan pabrik dalam memantau daftar pesanan beras, menyaring pesanan berdasarkan status, dan memperbarui status pesanan secara *real-time*. Aplikasi ini mengutamakan tata letak responsif (1 kolom untuk HP, 2 kolom untuk Desktop/Web) serta telah dilengkapi dengan *testing*.

## Fitur Utama
1. Menampilkan daftar pesanan (Mock Data).
2. Filter status pesanan (Diproses, Dikirim, Selesai).
3. Halaman detail pesanan.
4. Pembaruan status pesanan secara langsung (sinkronisasi state).

## Cara Menjalankan
1. Buka terminal dan masuk ke folder `final-app`.
2. Jalankan `flutter pub get`.
3. Jalankan `flutter analyze` (pastikan *No issues found*).
4. Jalankan `flutter test` (pastikan *All tests passed*).
5. Jalankan aplikasi dengan `flutter run -d chrome`.

## Versi
`1.0.0` (Final Release)

## Batasan
- Data pesanan masih berupa data statis (Mock) di dalam kode, belum terhubung ke database/REST API sungguhan.
- Build aplikasi Android (APK) belum dapat dilakukan karena kendala Android SDK pada environment pengembang.

## Deklarasi Penggunaan AI
Deklarasi penggunaan AI: Claude — membantu menyusun pola arsitektur dan skenario pengujian; kode, pengujian, dan dokumentasi diverifikasi oleh penulis.