# Security Checklist — FasKampus

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 12 — Validasi dan Keamanan Praktis  
**CPMK:** CPMK-4  
**Project:** FasKampus  
**Program Studi:** Sistem Informasi

## 1. Tujuan

Dokumen ini digunakan untuk memeriksa penerapan validasi input dan keamanan dasar pada aplikasi FasKampus.

Pemeriksaan disesuaikan dengan fitur pengajuan peminjaman fasilitas, pemilihan lampiran, CRUD lokal, dan integrasi REST API.

## 2. Security Checklist

| No. | Risiko atau pemeriksaan | Status | Bukti |
|:---:|:------------------------|:------:|:------|
| 1 | Input wajib divalidasi | Selesai | `lib/form_interaksi.dart` — validator fasilitas, tanggal, jam, dan tujuan kegiatan |
| 2 | Format dan batas input diperiksa | Selesai | `lib/form_interaksi.dart` — tujuan minimal 5 dan maksimal 200 karakter, serta pemeriksaan format dan ukuran lampiran |
| 3 | HTTPS digunakan untuk komunikasi API | Sebagian | `lib/service_api.dart` — menggunakan skema HTTPS, tetapi alamat API masih berupa placeholder |
| 4 | Token tidak ditulis pada source code | Belum | Belum ada implementasi autentikasi dan token yang dapat diperiksa |
| 5 | Token tidak dicetak pada log | Belum | Belum ada implementasi token yang dapat diperiksa |
| 6 | Token dihapus saat logout | Belum | Fitur autentikasi dan logout belum tersedia |
| 7 | Permission sesuai fitur | Selesai | `lib/form_interaksi.dart` menggunakan `file_picker` untuk memilih dokumen; tidak meminta akses kamera |
| 8 | Permission ditolak atau akses gagal ditangani | Sebagian | `lib/form_interaksi.dart` menangani pembatalan dan kesalahan pemilihan dokumen; pengujian penolakan akses platform masih perlu dilakukan |
| 9 | Pesan error tidak membocorkan data | Sebagian | Pesan error pada service API telah dibuat umum; penanganan error pada seluruh halaman masih perlu diperiksa |
| 10 | Dependency dan batasan keamanan didokumentasikan | Selesai | `pubspec.yaml`, `README.md`, dan dokumen validasi input |

## 3. Catatan Pemeriksaan

### 3.1 Validasi Input

Form pengajuan sudah memiliki pemeriksaan fasilitas, tanggal, jam mulai, jam selesai, dan tujuan kegiatan.

Tujuan kegiatan diwajibkan memiliki minimal 5 karakter dan maksimal 200 karakter. Tanggal pengajuan tidak boleh menggunakan tanggal yang sudah lewat, sedangkan jam selesai harus lebih akhir daripada jam mulai.

Pemilihan lampiran juga dibatasi pada format PDF, DOC, dan DOCX dengan ukuran maksimal 5 MB.

Pemeriksaan tersebut dilakukan pada sisi aplikasi Flutter sebelum data pengajuan diteruskan ke proses berikutnya.

### 3.2 HTTPS

Pada `service_api.dart`, komunikasi GET dan POST menggunakan alamat dasar dengan skema HTTPS.

Namun, alamat yang digunakan saat ini masih berupa placeholder:

`https://alamat-api-tidak-valid.example`

Oleh karena itu, penggunaan skema HTTPS sudah terlihat pada kode, tetapi koneksi ke server aktif belum dapat diverifikasi.

Sebelum aplikasi dihubungkan dengan backend yang sebenarnya, alamat tersebut harus diganti dengan alamat API yang valid dan menggunakan HTTPS.

### 3.3 Token dan Autentikasi

Pada kode yang diperiksa belum ditemukan implementasi login, token autentikasi, maupun secure storage.

Oleh karena itu, pemeriksaan token belum dapat dinyatakan selesai.

Jika autentikasi ditambahkan pada pengembangan berikutnya, token perlu disimpan menggunakan mekanisme penyimpanan aman pada platform, tidak ditulis langsung pada source code, tidak dicetak pada log, dan dihapus ketika pengguna logout.

### 3.4 Permission

Fitur lampiran menggunakan package `file_picker` untuk memilih dokumen PDF, DOC, atau DOCX.

Fitur kamera tidak digunakan karena kebutuhan FasKampus adalah melampirkan dokumen yang sudah tersedia pada perangkat.

Pengguna juga dapat membatalkan pemilihan dokumen tanpa harus mengirimkan lampiran.

### 3.5 Penanganan Pesan Error

Pesan kesalahan kepada pengguna sebaiknya menggunakan kalimat umum dan mudah dipahami.

Detail exception, alamat internal, token, maupun informasi sensitif tidak boleh ditampilkan langsung kepada pengguna.

Pada service API, penanganan error telah disesuaikan agar tidak meneruskan detail exception yang tidak diperlukan. Pemeriksaan terhadap seluruh halaman aplikasi tetap perlu dilakukan.

## 4. Kesimpulan

Berdasarkan pemeriksaan kode, FasKampus sudah menerapkan validasi dasar pada form pengajuan dan pembatasan pemilihan dokumen.

Beberapa pemeriksaan keamanan masih berstatus sebagian atau belum, terutama koneksi ke backend aktif, autentikasi, pengelolaan token, dan pengujian permission pada berbagai kondisi perangkat.

Status checklist ini menggambarkan kondisi implementasi yang diperiksa dan bukan hasil audit keamanan formal.

Dokumen perlu diperbarui kembali apabila terdapat perubahan fitur atau penambahan backend pada project FasKampus.