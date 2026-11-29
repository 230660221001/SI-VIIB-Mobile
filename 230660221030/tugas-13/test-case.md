# Test Case — PustakaKu

## Pengujian Fungsional

| **ID** | **Skenario Pengujian** | **Kondisi Awal** | **Langkah Pengujian** | **Input** | **Expected Result** | **Actual Result** | **Status** |
|---|---|---|---|---|---|---|---|
| TC-01 | Menampilkan halaman katalog | Aplikasi PustakaKu dibuka. | Memeriksa tampilan halaman utama dan katalog. | - | Seluruh elemen halaman katalog ditampilkan dengan benar. | Halaman katalog dan seluruh elemen tampil dengan benar. | Lulus |
| TC-02 | Menambahkan buku dengan data valid | Pengguna berada di halaman tambah buku. | Mengisi seluruh formulir dan menekan tombol Simpan Buku. | Judul: Dasar Sistem Informasi; Penulis: Andi Saputra; Deskripsi: Buku pengantar sistem informasi; Stok: 10. | Data buku berhasil disimpan dan ditampilkan pada katalog. | Buku berhasil disimpan dan muncul di katalog. | Lulus |
| TC-03 | Validasi judul buku kosong | Formulir tambah buku terbuka. | Mengosongkan judul, mengisi kolom lainnya, lalu menekan Simpan Buku. | Judul kosong. | Sistem menolak penyimpanan dan menampilkan pesan validasi. | Sistem menolak penyimpanan dan menampilkan pesan bahwa judul buku harus diisi. | Lulus |
| TC-04 | Validasi penulis buku kosong | Formulir tambah buku terbuka. | Mengosongkan penulis, mengisi kolom lainnya, lalu menekan Simpan Buku. | Penulis kosong. | Sistem menolak penyimpanan dan menampilkan pesan validasi. | Sistem menolak penyimpanan dan menampilkan pesan bahwa penulis harus diisi. | Lulus |
| TC-05 | Validasi deskripsi buku kosong | Formulir tambah buku terbuka. | Mengosongkan deskripsi, mengisi kolom lainnya, lalu menekan Simpan Buku. | Deskripsi kosong. | Sistem menolak penyimpanan dan menampilkan pesan validasi. | Sistem menolak penyimpanan dan menampilkan pesan bahwa deskripsi harus diisi. | Lulus |
| TC-06 | Validasi stok buku negatif | Formulir tambah buku terbuka. | Mengisi stok dengan angka negatif, lalu menekan Simpan Buku. | Stok: -5. | Sistem menolak nilai stok negatif dan menampilkan pesan validasi. | Sistem menolak penyimpanan karena stok tidak boleh bernilai negatif. | Lulus |
| TC-07 | Memilih dan menyimpan foto buku | Buku telah tersedia pada katalog. | Memilih foto dari perangkat, menyimpan, lalu memeriksa tampilan buku. | File gambar. | Foto berhasil dipilih, disimpan, dan ditampilkan pada buku. | Foto berhasil dipilih, disimpan, dan ditampilkan pada buku. | Lulus |
| TC-08 | Mengunggah dan mengunduh dokumen pendukung | Pengguna berada di formulir tambah buku. | Memilih dokumen PDF, menyimpan buku, membuka detail, lalu mengunduh dokumen. | File PDF. | Dokumen berhasil disimpan, nama file ditampilkan, dan dokumen dapat diunduh kembali. | Dokumen berhasil disimpan, nama file tampil, dan file berhasil diunduh serta dibuka. | Lulus |

## Ringkasan Hasil Pengujian

| **Keterangan** | **Jumlah** |
|---|---:|
| Total test case | 8 |
| Pengujian berhasil | 8 |
| Pengujian gagal | 0 |
| Persentase keberhasilan | 100% |

**Kesimpulan:** Berdasarkan pengujian fungsional yang telah dilakukan, seluruh 8 skenario pengujian pada aplikasi PustakaKu berhasil dijalankan sesuai dengan hasil yang diharapkan.