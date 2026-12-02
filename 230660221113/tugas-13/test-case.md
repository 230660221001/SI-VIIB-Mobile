# Test Case — Tugas 13 FasKampus

## 1. Tujuan Pengujian

Pengujian dilakukan untuk memastikan fitur utama aplikasi FasKampus berjalan sesuai kebutuhan, terutama pada form pengajuan, validasi input, pengelolaan data lokal, dan komunikasi API.

## 2. Daftar Test Case

| ID | Skenario | Kondisi awal | Langkah | Expected Result | Actual Result | Status |
|---|---|---|---|---|---|---|
| TC-01 | Menampilkan halaman utama | Aplikasi berhasil dijalankan | Buka aplikasi FasKampus | Halaman utama tampil dengan baik | Diisi setelah pengujian | Belum diuji |
| TC-02 | Mengirim form pengajuan valid | Halaman form terbuka | Pilih fasilitas, isi tanggal, jam, tujuan minimal 5 karakter, lalu tekan Simpan dan Konfirmasi | Data pengajuan berhasil diteruskan ke penyimpanan lokal | Diisi setelah pengujian | Belum diuji |
| TC-03 | Fasilitas tidak dipilih | Form pengajuan terbuka | Biarkan pilihan fasilitas kosong, lalu tekan Simpan | Pesan validasi fasilitas wajib dipilih tampil | Diisi setelah pengujian | Belum diuji |
| TC-04 | Tanggal tidak diisi | Form pengajuan terbuka | Kosongkan tanggal, isi data lainnya, lalu tekan Simpan | Pesan validasi tanggal wajib dipilih tampil | Diisi setelah pengujian | Belum diuji |
| TC-05 | Tujuan pengajuan kosong | Form pengajuan terbuka | Kosongkan tujuan, lalu tekan Simpan | Pesan tujuan wajib diisi tampil | Diisi setelah pengujian | Belum diuji |
| TC-06 | Tujuan kurang dari 5 karakter | Form pengajuan terbuka | Isi tujuan kurang dari 5 karakter, lalu tekan Simpan | Pesan tujuan minimal 5 karakter tampil | Diisi setelah pengujian | Belum diuji |
| TC-07 | Tujuan lebih dari 200 karakter | Form pengajuan terbuka | Isi tujuan melebihi batas 200 karakter | Pesan tujuan maksimal 200 karakter tampil | Diisi setelah pengujian | Belum diuji |
| TC-08 | Memilih lampiran melebihi 5 MB | Form pengajuan terbuka | Pilih dokumen dengan ukuran lebih dari 5 MB | Dokumen ditolak dan pesan batas ukuran tampil | Diisi setelah pengujian | Belum diuji |
| TC-09 | Menghapus pengajuan | Terdapat data pengajuan pada daftar | Tekan tombol hapus, kemudian konfirmasi | Data yang dipilih hilang dari daftar | Diisi setelah pengujian | Belum diuji |
| TC-10 | API gagal diakses | Halaman API dibuka | Jalankan permintaan menggunakan alamat API yang tersedia | Aplikasi menampilkan pesan kegagalan yang aman dan tidak menampilkan detail sensitif | Diisi setelah pengujian | Belum diuji |

## 3. Keterangan Status

- **Lulus:** hasil aktual sesuai dengan hasil yang diharapkan.
- **Gagal:** hasil aktual tidak sesuai dengan hasil yang diharapkan.
- **Belum diuji:** skenario belum dijalankan.

## 4. Catatan Pengujian

1. Pengujian dilakukan pada project Flutter FasKampus.
2. Hasil aktual diisi berdasarkan pengujian langsung.
3. Skenario yang gagal akan diperiksa untuk menemukan penyebab masalah.
4. Setelah perbaikan dilakukan, skenario terkait harus diuji kembali sebagai test regresi.
5. Pengujian API perlu memperhatikan bahwa service pengajuan saat ini masih menggunakan alamat placeholder.