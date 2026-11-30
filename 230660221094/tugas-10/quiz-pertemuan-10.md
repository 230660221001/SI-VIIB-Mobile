# Kuis Pertemuan 10 — Integrasi Data dan Proses Bisnis Sistem Informasi

**Nama:** Kikania Zahra  
**NIM:** 230660221094  
**Kelas:** SI-VIIB  
**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 10  
**CPMK:** CPMK-3  
**Proyek:** SIPUSKAM — Sistem Informasi Perpustakaan Kampus

## Petunjuk

- Waktu pengerjaan: 20 menit.
- Jawab seluruh 5 soal.
- Jelaskan alasan teknis, bukan hanya menyebutkan istilah.
- Gunakan contoh dari proyek yang dikembangkan.

---

## Soal 1 — Integrasi Data

**Pertanyaan:**

Jelaskan pengertian integrasi data pada aplikasi mobile dan berikan satu contoh dari proses bisnis sistem informasi. Jelaskan pula pertukaran pengenal yang menghubungkan data tersebut.

**Jawaban:**

Integrasi data pada aplikasi mobile merupakan proses menggabungkan data yang berasal dari dua atau lebih sumber agar dapat digunakan secara bersamaan dalam satu aplikasi. Integrasi ini memungkinkan informasi dari beberapa endpoint API saling berhubungan sehingga menghasilkan informasi yang lebih lengkap.

Contohnya pada proyek SIPUSKAM, aplikasi mengambil data dari dua endpoint, yaitu `/posts` dan `/users`. Data dari endpoint `/posts` digunakan sebagai data buku simulasi, sedangkan endpoint `/users` digunakan untuk memperoleh informasi pengguna.

Kedua data tersebut dihubungkan menggunakan pengenal yang sama-sama berkaitan, yaitu `userId` pada data post dan `id` pada data pengguna. Apabila nilai `userId` sama dengan `id`, informasi pengguna dapat dihubungkan dengan data buku simulasi yang bersangkutan.

Dengan integrasi tersebut, aplikasi dapat menampilkan informasi buku simulasi beserta nama dan email pengguna dalam satu halaman.

## Soal 2 — Future.wait

**Pertanyaan:**

Kapan `Future.wait()` digunakan pada integrasi beberapa endpoint? Jelaskan pula kondisi yang mengharuskan permintaan dijalankan secara berurutan.

**Jawaban:**

`Future.wait()` digunakan ketika aplikasi perlu menjalankan beberapa proses asynchronous secara bersamaan dan proses-proses tersebut tidak saling bergantung pada hasil satu sama lain.

Pada proyek SIPUSKAM, `Future.wait()` digunakan untuk mengambil data dari endpoint `/posts` dan `/users` secara bersamaan. Kedua permintaan dapat dijalankan secara paralel karena masing-masing endpoint dapat memberikan respons tanpa harus menunggu hasil endpoint lainnya.

Contoh penerapannya:

```dart
final hasil = await Future.wait([
  getDaftarBuku(),
  getDaftarPengguna(),
]);
```

Setelah kedua permintaan selesai, hasilnya dapat digunakan untuk proses penggabungan data.

Sementara itu, permintaan harus dijalankan secara berurutan apabila permintaan berikutnya membutuhkan hasil dari permintaan sebelumnya. Contohnya, aplikasi harus mengambil token autentikasi terlebih dahulu sebelum mengirim permintaan ke endpoint yang membutuhkan token tersebut.

Jadi, `Future.wait()` lebih tepat digunakan untuk permintaan yang tidak saling bergantung, sedangkan proses berurutan digunakan ketika terdapat ketergantungan data atau proses.

## Soal 3 — Model dan fromJson

**Pertanyaan:**

Sebutkan field yang dibutuhkan model `DataPengajuan` untuk menghubungkan pengguna dan pengajuan. Jelaskan cara `fromJson()` menangani bidang yang tidak tersedia pada respons.

**Jawaban:**

Model `DataPengajuan` secara umum membutuhkan beberapa field untuk menyimpan informasi pengajuan dan menghubungkannya dengan pengguna.

Field yang dapat digunakan antara lain:

1. `id`: sebagai identitas unik pengajuan.
2. `userId`: sebagai pengenal pengguna yang mengajukan.
3. `judul`: sebagai judul atau nama pengajuan.
4. `deskripsi`: sebagai keterangan pengajuan.
5. `status`: sebagai status proses pengajuan.

Field `userId` berfungsi sebagai penghubung antara data pengajuan dan data pengguna. Nilai tersebut dicocokkan dengan field `id` pada model pengguna.

Fungsi `fromJson()` digunakan untuk mengubah data JSON dari API menjadi objek Dart. Apabila suatu field tidak tersedia atau bernilai null, aplikasi dapat memberikan nilai default agar proses parsing tidak menyebabkan kesalahan.

Contoh:

```dart
factory DataPengajuan.fromJson(Map<String, dynamic> json) {
  return DataPengajuan(
    id: json['id']?.toString() ?? '',
    userId: json['userId'] is int ? json['userId'] : 0,
    judul: json['judul']?.toString() ?? 'Tidak ada judul',
    deskripsi: json['deskripsi']?.toString() ?? '',
    status: json['status']?.toString() ?? 'Belum diproses',
  );
}
```

Pada proyek SIPUSKAM yang saya kembangkan, model yang benar-benar digunakan adalah `DataBuku` dan `DataPengguna`, bukan `DataPengajuan`. Namun, konsep pemetaan JSON dan penggunaan `userId` sebagai penghubung data diterapkan dengan prinsip yang sama.

## Soal 4 — Lapisan Layanan

**Pertanyaan:**

Jelaskan tanggung jawab service layer dibandingkan widget pada integrasi data. Mengapa penggabungan data sebaiknya tidak ditulis langsung di dalam widget?

**Jawaban:**

Service layer bertanggung jawab mengelola proses komunikasi dengan API, mengambil data dari endpoint, memeriksa status respons, melakukan parsing JSON, menangani kesalahan, dan menggabungkan data dari beberapa sumber.

Sementara itu, widget bertanggung jawab mengatur tampilan antarmuka aplikasi, seperti menampilkan indikator loading, daftar data, pesan kesalahan, dan tombol untuk mencoba kembali.

Pada proyek SIPUSKAM, service layer diterapkan melalui class `ServiceIntegrasi` yang terdapat pada file `service-integrasi.dart`. Class tersebut memiliki fungsi `getDaftarBuku()`, `getDaftarPengguna()`, dan `getDataTerintegrasi()`.

Penggabungan data sebaiknya tidak ditulis langsung di dalam widget karena dapat membuat kode tampilan menjadi terlalu panjang dan sulit dipelihara. Dengan memisahkan proses integrasi ke dalam service layer, kode menjadi lebih terstruktur, mudah digunakan kembali, lebih mudah diuji, dan lebih mudah diperbaiki apabila terjadi kesalahan.

Dengan demikian, widget dapat lebih berfokus pada penyajian data, sedangkan service layer berfokus pada pengelolaan data.

## Soal 5 — Status Halaman

**Pertanyaan:**

Sebutkan keadaan yang perlu ditangani pada halaman integrasi data. Jelaskan pula mengapa kondisi data kosong perlu dibedakan dari kondisi error.

**Jawaban:**

Halaman integrasi data perlu menangani beberapa keadaan agar pengguna memperoleh informasi yang jelas selama proses pengambilan data berlangsung.

Keadaan tersebut meliputi:

1. **Loading:** kondisi ketika aplikasi sedang mengambil data dari API. Pada SIPUSKAM, kondisi ini ditampilkan menggunakan `CircularProgressIndicator`.
2. **Success:** kondisi ketika data berhasil diperoleh dan dapat ditampilkan dalam bentuk daftar.
3. **Empty:** kondisi ketika proses pengambilan data berhasil, tetapi tidak terdapat data yang dapat ditampilkan.
4. **Error:** kondisi ketika proses pengambilan data mengalami kegagalan, misalnya karena koneksi internet bermasalah, timeout, atau respons API tidak sesuai.

Kondisi data kosong perlu dibedakan dari kondisi error karena keduanya memiliki arti yang berbeda. Data kosong berarti permintaan berhasil diproses, tetapi hasilnya tidak memiliki data. Sementara itu, error berarti aplikasi tidak berhasil menyelesaikan proses pengambilan atau pengolahan data.

Pada proyek SIPUSKAM, kondisi tersebut ditangani menggunakan `FutureBuilder`. Apabila terjadi error, aplikasi menampilkan pesan kesalahan dan tombol untuk mencoba kembali. Apabila data kosong, aplikasi menampilkan pesan bahwa belum ada data tersedia.

Pembedaan ini membantu pengguna memahami keadaan aplikasi dan mengetahui tindakan yang perlu dilakukan.

---

## Kesimpulan

Berdasarkan materi Pertemuan 10, integrasi data merupakan proses penting dalam pengembangan aplikasi mobile karena memungkinkan aplikasi menggabungkan informasi dari beberapa sumber API.

Melalui proyek SIPUSKAM, saya mempelajari penggunaan REST API, parsing JSON dengan `fromJson()`, pengambilan beberapa endpoint menggunakan `Future.wait()`, penggabungan data berdasarkan identifier, pemisahan service layer dan widget, serta penanganan berbagai keadaan halaman.

Dengan penerapan konsep tersebut, aplikasi menjadi lebih terstruktur dan mampu menyajikan informasi dari beberapa sumber data secara terpadu.