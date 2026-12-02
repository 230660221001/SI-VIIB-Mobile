# Tugas 12 — Validasi dan Keamanan Praktis FasKampus

## 1. Deskripsi Project

FasKampus merupakan aplikasi berbasis Flutter yang digunakan untuk membantu mahasiswa mengajukan peminjaman fasilitas kampus, seperti aula, ruang kelas, laboratorium, proyektor, dan perlengkapan kegiatan lainnya.

Pada Tugas 12, project FasKampus dikembangkan dengan menambahkan validasi input dan menerapkan beberapa pemeriksaan keamanan dasar agar data pengajuan yang dimasukkan pengguna lebih terkontrol.

## 2. Tujuan Pengerjaan

Tujuan pengerjaan Tugas 12 adalah:

1. Menerapkan validasi pada setiap input penting.
2. Membatasi format dan ukuran file lampiran.
3. Memberikan pesan kesalahan yang mudah dipahami pengguna.
4. Mengurangi risiko input yang tidak sesuai.
5. Mendokumentasikan pemeriksaan keamanan pada aplikasi.
6. Mengidentifikasi keterbatasan keamanan yang masih perlu diperbaiki.

## 3. Struktur Folder

```text
tugas-12/
├── security-checklist.md
├── validasi-input.md
├── lib/
│   ├── main.dart
│   ├── halaman_utama.dart
│   ├── form_interaksi.dart
│   ├── data_pengajuan.dart
│   ├── crud_lokal.dart
│   ├── halaman_api.dart
│   └── service_api.dart
├── README.md
└── refleksi.md
```

Struktur folder dan nama file dapat disesuaikan dengan susunan project yang dikumpulkan.

## 4. Validasi Input

Validasi dilakukan pada beberapa bagian formulir pengajuan fasilitas, yaitu:

| No. | Input | Aturan Validasi |
|---|---|---|
| 1 | Fasilitas | Wajib memilih fasilitas |
| 2 | Tanggal | Wajib diisi dan tidak boleh menggunakan tanggal yang sudah lewat |
| 3 | Jam mulai | Wajib diisi |
| 4 | Jam selesai | Wajib diisi dan harus lebih akhir dari jam mulai |
| 5 | Tujuan kegiatan | Wajib diisi minimal 5 karakter dan maksimal 200 karakter |
| 6 | Lampiran | Hanya menerima PDF, DOC, dan DOCX dengan ukuran maksimal 5 MB |

Validasi dilakukan sebelum data pengajuan dikirim atau disimpan. Apabila terdapat input yang tidak sesuai, aplikasi menampilkan pesan kesalahan agar pengguna dapat memperbaikinya.

## 5. Pemeriksaan Keamanan

Beberapa pemeriksaan keamanan yang menjadi perhatian dalam Tugas 12 meliputi:

- Memastikan input wajib tidak kosong.
- Memeriksa format dan batasan input.
- Membatasi jenis dan ukuran file lampiran.
- Menghindari penampilan detail kesalahan internal kepada pengguna.
- Memastikan informasi sensitif tidak ditulis langsung di dalam kode sumber.
- Menghindari pencatatan token atau data pribadi ke dalam log.
- Memeriksa penggunaan HTTPS pada komunikasi API apabila digunakan.
- Mendokumentasikan izin aplikasi dan keterbatasan keamanan.

Hasil pemeriksaan setiap poin dapat dilihat pada file `security-checklist.md`.

## 6. Dependencies

Dependencies utama yang digunakan dalam project FasKampus antara lain:

- `flutter` — framework utama untuk membangun aplikasi.
- `file_picker` — digunakan untuk memilih file lampiran.
- `http` — digunakan untuk komunikasi dengan REST API.

Untuk memastikan seluruh dependencies terpasang, jalankan perintah:

```bash
flutter pub get
```

## 7. Cara Menjalankan Project

1. Buka folder project FasKampus melalui Visual Studio Code.
2. Pastikan Flutter SDK sudah terpasang.
3. Buka terminal pada folder project.
4. Jalankan perintah berikut:

```bash
flutter pub get
```

5. Periksa kesalahan kode menggunakan:

```bash
flutter analyze
```

6. Jalankan aplikasi melalui Chrome:

```bash
flutter run -d chrome
```

Jika menggunakan emulator Android, pastikan emulator sudah aktif kemudian jalankan:

```bash
flutter run
```

## 8. Pengujian

Pengujian dilakukan dengan mencoba beberapa kondisi input pada formulir pengajuan, seperti:

1. Mengirim formulir tanpa memilih fasilitas.
2. Mengirim formulir tanpa mengisi tujuan kegiatan.
3. Mengisi tujuan kegiatan kurang dari 5 karakter.
4. Mengisi tujuan kegiatan lebih dari 200 karakter.
5. Memilih tanggal yang sudah lewat.
6. Mengisi jam selesai lebih awal atau sama dengan jam mulai.
7. Memilih file dengan ekstensi yang tidak diperbolehkan.
8. Memilih file yang ukurannya melebihi batas maksimal.

Hasil pengujian dicatat pada file `validasi-input.md`. Pengujian dinyatakan berhasil apabila aplikasi menolak input yang tidak sesuai dan menampilkan pesan kesalahan yang tepat.

## 9. Keterbatasan Keamanan

Beberapa hal yang masih menjadi keterbatasan pada project ini:

- Validasi pada aplikasi Flutter merupakan validasi sisi client sehingga tetap perlu pemeriksaan ulang pada server.
- Pemeriksaan ekstensi dan ukuran file belum memastikan isi file benar-benar aman.
- Keamanan komunikasi API bergantung pada konfigurasi server dan penggunaan HTTPS.
- Pengelolaan autentikasi dan token perlu ditingkatkan apabila aplikasi sudah menggunakan akun pengguna.
- Pengujian keamanan yang dilakukan masih berupa pemeriksaan dasar dan belum mencakup pengujian penetrasi.

## 10. File Dokumentasi

| File | Keterangan |
|---|---|
| `security-checklist.md` | Dokumentasi pemeriksaan keamanan aplikasi |
| `validasi-input.md` | Dokumentasi aturan dan hasil pengujian validasi input |
| `refleksi.md` | Refleksi hasil pengerjaan Tugas 12 |
| `README.md` | Panduan dan dokumentasi project |

## 11. Kesimpulan

Melalui pengerjaan Tugas 12, aplikasi FasKampus telah dikembangkan dengan memperhatikan validasi input dan keamanan dasar. Validasi membantu memastikan data pengajuan sesuai dengan aturan yang ditentukan, sedangkan checklist keamanan digunakan untuk mengidentifikasi bagian aplikasi yang perlu diperhatikan.

Pengembangan keamanan masih dapat dilanjutkan, terutama pada validasi sisi server, pemeriksaan isi file lampiran, dan pengamanan komunikasi API.

## 12. Pernyataan Penggunaan AI

Dalam pengerjaan tugas ini, AI digunakan sebagai alat bantu untuk memahami materi, membantu menemukan kesalahan kode, dan menyusun dokumentasi. Penyesuaian serta pengujian project tetap dilakukan berdasarkan kebutuhan aplikasi FasKampus.
