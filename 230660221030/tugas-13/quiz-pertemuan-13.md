# Jawaban Quiz Pertemuan 13 — Testing, Debugging, dan Perbaikan

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Nama Aplikasi:** PustakaKu

### Soal 1 — Test Case

Komponen utama test case meliputi:

1. **ID Test Case:** Identitas atau kode unik pengujian.
2. **Skenario Pengujian:** Fitur atau kondisi yang akan diuji.
3. **Kondisi Awal:** Keadaan aplikasi sebelum pengujian dilakukan.
4. **Langkah Pengujian:** Tahapan yang dilakukan oleh penguji.
5. **Input:** Data yang dimasukkan selama pengujian.
6. **Expected Result:** Hasil yang diharapkan sesuai dengan kebutuhan sistem.
7. **Actual Result:** Hasil yang benar-benar terjadi ketika pengujian dilakukan.
8. **Status:** Keterangan apakah pengujian berhasil (lulus) atau gagal.

Perbedaan expected result dan actual result terletak pada hasilnya. Expected result merupakan hasil yang seharusnya terjadi, sedangkan actual result merupakan hasil nyata yang diperoleh setelah fitur dijalankan. Apabila keduanya sesuai, test case dinyatakan lulus.

### Soal 2 — Jenis Testing

Berikut perbedaan beberapa jenis pengujian dalam Flutter:

1. **Static Analysis:** Pemeriksaan kode program untuk menemukan kesalahan penulisan, penggunaan variabel, dan masalah kode lainnya tanpa menjalankan aplikasi. Contohnya menggunakan perintah `flutter analyze`.
2. **Unit Test:** Pengujian bagian terkecil dari program, seperti fungsi atau metode, untuk memastikan hasil perhitungannya sesuai dengan yang diharapkan.
3. **Widget Test:** Pengujian komponen antarmuka Flutter untuk memastikan widget ditampilkan dan berinteraksi dengan benar.
4. **Integration Test:** Pengujian beberapa bagian sistem secara bersamaan untuk memastikan fitur dan komponennya dapat bekerja dengan baik ketika digabungkan.
5. **Manual Functional Test:** Pengujian yang dilakukan secara langsung oleh pengguna atau penguji dengan menjalankan aplikasi dan memeriksa apakah setiap fitur berjalan sesuai kebutuhan.

### Soal 3 — Widget Test

Dalam Flutter, terdapat beberapa fungsi utama yang digunakan pada widget testing, yaitu:

1. **pumpWidget:** Digunakan untuk menampilkan widget yang akan diuji ke dalam lingkungan pengujian.
2. **find:** Digunakan untuk mencari widget tertentu berdasarkan teks, jenis widget, atau karakteristik lainnya.
3. **tap:** Digunakan untuk melakukan simulasi tindakan menekan tombol atau widget.
4. **pump:** Digunakan untuk memperbarui tampilan setelah terjadi perubahan keadaan atau interaksi pada widget.
5. **expect:** Digunakan untuk membandingkan hasil pengujian dengan kondisi yang diharapkan.

Kelima fungsi tersebut membantu pengembang memastikan bahwa tampilan dan interaksi pada aplikasi berjalan sesuai dengan kebutuhan.

### Soal 4 — Debugging

Apabila tombol simpan menghasilkan dua data ketika ditekan dua kali, langkah debugging yang dapat dilakukan adalah:

1. **Mereproduksi masalah:** Menjalankan aplikasi dan menekan tombol simpan dua kali untuk memastikan masalah benar-benar terjadi.
2. **Mencatat hasil aktual:** Memeriksa apakah dua data yang sama tersimpan meskipun pengguna hanya bermaksud melakukan satu kali penyimpanan.
3. **Memeriksa kode:** Menelusuri fungsi penyimpanan, event `onPressed`, dan proses pemanggilan fungsi simpan untuk mengetahui apakah terdapat pemanggilan ganda.
4. **Memeriksa log:** Menggunakan `debugPrint` untuk mengetahui berapa kali fungsi penyimpanan dijalankan.
5. **Menentukan penyebab:** Memastikan apakah masalah terjadi karena tombol masih dapat ditekan ketika proses penyimpanan berlangsung atau terdapat pemanggilan fungsi yang berulang.
6. **Melakukan perbaikan:** Menonaktifkan tombol simpan sementara proses penyimpanan berlangsung menggunakan variabel status, misalnya `_isSaving`.
7. **Melakukan pengujian ulang:** Menekan tombol simpan beberapa kali dan memastikan hanya satu data yang tersimpan untuk satu proses pengajuan.

### Soal 5 — Regresi

Regression testing merupakan pengujian ulang terhadap fitur yang sebelumnya sudah berjalan dengan baik setelah dilakukan perbaikan atau perubahan kode. Tujuannya adalah memastikan perubahan tersebut tidak menyebabkan kerusakan pada fitur lain.

Contohnya, pada form pengajuan, pengembang memperbaiki validasi agar kolom judul wajib diisi. Setelah perbaikan dilakukan, pengujian tidak hanya dilakukan pada kolom judul, tetapi juga pada kolom lainnya, seperti penulis, deskripsi, dan stok.

Dengan demikian, pengembang dapat memastikan bahwa validasi baru berjalan dengan benar dan fitur penyimpanan data tetap berfungsi seperti sebelumnya.

### Soal 6 — Integritas Testing

Menghapus assertion atau mengubah expected result hanya agar test dinyatakan lulus merupakan praktik yang salah karena dapat menyembunyikan kesalahan yang sebenarnya terdapat pada aplikasi.

Assertion digunakan untuk memeriksa apakah hasil aktual sesuai dengan hasil yang diharapkan. Jika assertion dihapus atau expected result diubah tanpa alasan teknis yang benar, hasil pengujian tidak lagi mencerminkan kondisi aplikasi yang sebenarnya.

Praktik tersebut dapat menyebabkan bug tidak terdeteksi dan menurunkan kualitas aplikasi. Oleh karena itu, perbaikan harus dilakukan pada kode program yang menjadi penyebab masalah, bukan dengan mengubah pengujian hanya agar terlihat berhasil.