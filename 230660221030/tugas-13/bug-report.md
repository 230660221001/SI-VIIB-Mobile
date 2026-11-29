## Bug Report

| **Bagian** | **Isi** |
|---|---|
| ID bug | BUG-01 |
| Skenario reproduksi | Menghapus salah satu buku melalui halaman Katalog Buku pada aplikasi PustakaKu. |
| Expected result | Buku yang telah dihapus tidak lagi muncul pada katalog dan data foto serta dokumen pendukungnya ikut terhapus. |
| Actual result | Buku berhasil dihapus dari penyimpanan, tetapi masih muncul pada halaman katalog yang sedang terbuka. |
| Dugaan penyebab | Halaman `KatalogScreen` menggunakan `StatelessWidget`, sehingga perubahan data pada halaman sebelumnya tidak otomatis memperbarui tampilan katalog yang sedang terbuka. |
| Perbaikan | Menambahkan navigasi kembali ke halaman sebelumnya setelah proses penghapusan berhasil agar katalog menampilkan data terbaru. |
| Test regresi | Menghapus kembali salah satu buku setelah perbaikan diterapkan. Hasilnya, buku tidak lagi muncul pada katalog dan proses penghapusan berjalan dengan benar. |

**Status:** Fixed — bug berhasil diperbaiki dan pengujian ulang berhasil.