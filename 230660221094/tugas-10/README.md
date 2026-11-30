# Tugas 10 — Integrasi Data dan Proses Bisnis SIPUSKAM

## 1. Deskripsi Proyek

SIPUSKAM (Sistem Informasi Perpustakaan Kampus) merupakan aplikasi mobile berbasis Flutter yang dikembangkan untuk membantu pengelolaan dan penyajian informasi perpustakaan kampus.

Pada Tugas 10, aplikasi dikembangkan dengan menambahkan fitur integrasi data dari dua endpoint REST API. Integrasi ini bertujuan untuk menggabungkan data dari beberapa sumber agar dapat ditampilkan secara terpadu dalam satu halaman.

## 2. Tujuan Pengerjaan

Tujuan pengerjaan Tugas 10 adalah:

1. Memahami proses integrasi data dari beberapa endpoint REST API.
2. Mengimplementasikan komunikasi HTTP menggunakan package `http`.
3. Mengubah respons JSON menjadi model Dart menggunakan `fromJson()`.
4. Mengambil beberapa sumber data secara bersamaan menggunakan `Future.wait()`.
5. Menggabungkan data berdasarkan identifier.
6. Memisahkan proses pengolahan data ke dalam service layer.
7. Menangani kondisi loading, success, empty, dan error.

## 3. Teknologi yang Digunakan

| Teknologi | Fungsi |
|---|---|
| Flutter | Framework pengembangan aplikasi mobile |
| Dart | Bahasa pemrograman |
| REST API | Sumber data aplikasi |
| JSONPlaceholder | Penyedia data API simulasi |
| HTTP | Mengirim permintaan ke endpoint API |
| Future.wait() | Menjalankan beberapa permintaan asynchronous secara bersamaan |
| FutureBuilder | Mengelola tampilan berdasarkan kondisi Future |

## 4. Sumber Endpoint API

Aplikasi menggunakan dua endpoint dari JSONPlaceholder.

| No. | Endpoint | Fungsi |
|---|---|---|
| 1 | https://jsonplaceholder.typicode.com/posts | Mengambil data post sebagai data buku simulasi |
| 2 | https://jsonplaceholder.typicode.com/users | Mengambil data pengguna |

**Catatan:** JSONPlaceholder merupakan API untuk data contoh. Endpoint `/posts` bukan database buku perpustakaan sebenarnya. Atribut `title` dipetakan sebagai judul simulasi, sedangkan `body` digunakan sebagai isi atau keterangan.

## 5. Model Data

Aplikasi menggunakan dua model utama.

### A. DataBuku

File: `lib/models/data-buku.dart`

Model ini digunakan untuk mengelola data buku simulasi yang diperoleh dari endpoint `/posts`.

Field yang digunakan:

- `id`
- `judul`
- `penulis` (menampung isi/keterangan dari data simulasi)
- `kategori`
- `status`
- `userId`

### B. DataPengguna

File: `lib/models/data-pengguna.dart`

Model ini digunakan untuk mengelola informasi pengguna dari endpoint `/users`.

Field yang digunakan:

- `id`
- `nama`
- `email`

Kedua model menggunakan fungsi `fromJson()` untuk mengubah respons JSON menjadi objek Dart.

## 6. Service Layer

File: `lib/services/service-integrasi.dart`

Service integrasi bertanggung jawab untuk melakukan komunikasi dengan API dan mengelola proses penggabungan data.

Fungsi utama yang digunakan:

| Fungsi | Tanggung Jawab |
|---|---|
| `getDaftarBuku()` | Mengambil data dari endpoint `/posts` |
| `getDaftarPengguna()` | Mengambil data dari endpoint `/users` |
| `getDataTerintegrasi()` | Menggabungkan data buku simulasi dan pengguna |

Service juga menerapkan pemeriksaan status HTTP, `try-catch`, dan timeout untuk menangani kesalahan pengambilan data.

## 7. Proses Integrasi Data

Proses integrasi pada aplikasi SIPUSKAM dilakukan melalui tahapan berikut:

1. Pengguna membuka halaman Integrasi Data SIPUSKAM.
2. Aplikasi memanggil fungsi `getDataTerintegrasi()`.
3. `Future.wait()` menjalankan permintaan ke endpoint `/posts` dan `/users` secara bersamaan.
4. Respons JSON diproses menggunakan model `DataBuku` dan `DataPengguna`.
5. Data digabungkan berdasarkan kecocokan `userId` pada data post dengan `id` pada data pengguna.
6. Hasil integrasi ditampilkan pada halaman aplikasi.

### Pemetaan Data

| Endpoint | Field API | Field Model |
|---|---|---|
| `/posts` | `id` | `id` |
| `/posts` | `title` | `judul` |
| `/posts` | `body` | `penulis` |
| `/posts` | `userId` | `userId` |
| `/users` | `id` | `id` |
| `/users` | `name` | `nama` |
| `/users` | `email` | `email` |

**Relasi:** `posts.userId` dicocokkan dengan `users.id`.

## 8. Tampilan dan Penanganan Status

Halaman integrasi dibuat pada file `lib/halaman-integrasi.dart`.

Halaman menggunakan `FutureBuilder` untuk menangani beberapa kondisi:

| Kondisi | Tampilan |
|---|---|
| Loading | Indikator proses pemuatan |
| Success | Daftar data hasil integrasi |
| Empty | Pesan belum ada data tersedia |
| Error | Pesan kesalahan dan tombol coba lagi |

Pengguna juga dapat memuat ulang data melalui fitur refresh.

## 9. Struktur File Tugas 10

```text
sipuskam/
├── lib/
│   ├── models/
│   │   ├── data-buku.dart
│   │   └── data-pengguna.dart
│   ├── services/
│   │   └── service-integrasi.dart
│   ├── main.dart
│   ├── form-interaksi.dart
│   ├── halaman-api.dart
│   ├── halaman-integrasi.dart
│   └── service-api.dart
│
├── diagram-integrasi.md
├── quiz-pertemuan10.md
├── refleksi-pertemuan10.md
├── README.md
└── pubspec.yaml
```

## 10. Cara Menjalankan Aplikasi

Pastikan Flutter dan Dart sudah terpasang.

Jalankan perintah berikut pada terminal VS Code:

```bash
flutter pub get
flutter run -d chrome
```

Untuk melakukan pemeriksaan kode:

```bash
flutter analyze
```

Untuk menjalankan pengujian:

```bash
flutter test
```

## 11. Hasil Pengujian

Pengujian dilakukan menggunakan perintah `flutter test`.

Hasil pengujian:

```text
00:01 +2: All tests passed!
```

Hasil tersebut menunjukkan bahwa dua pengujian yang tersedia berhasil dijalankan tanpa kegagalan.

Pemeriksaan menggunakan `flutter analyze` juga telah dilakukan. Hasilnya menunjukkan beberapa informasi lint terkait penamaan file dan penggunaan API yang deprecated, tanpa laporan error.

## 12. Dokumentasi Pendukung

Dokumentasi pengerjaan Tugas 10 meliputi:

1. `diagram-integrasi.md` — menjelaskan alur integrasi dua endpoint.
2. `quiz-pertemuan10.md` — berisi jawaban kuis Pertemuan 10.
3. `refleksi-pertemuan10.md` — berisi pengalaman, kendala, pembelajaran, dan deklarasi penggunaan AI.

## 13. Kesimpulan

Melalui Tugas 10, aplikasi SIPUSKAM telah dikembangkan dengan fitur integrasi data dari dua endpoint REST API. Data diambil secara bersamaan menggunakan `Future.wait()`, diproses melalui model Dart, kemudian digabungkan berdasarkan identifier yang sesuai.

Pengerjaan ini memberikan pemahaman mengenai komunikasi REST API, parsing JSON, integrasi beberapa sumber data, pemisahan service layer, serta penanganan berbagai kondisi pada halaman aplikasi.