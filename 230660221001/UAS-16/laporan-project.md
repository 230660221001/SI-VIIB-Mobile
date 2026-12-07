# Laporan Project Akhir — Sistem Penjualan Beras BSM

## 1. Judul
**Sistem Penjualan Beras BSM: Aplikasi Pemantauan dan Pengelolaan Pesanan Beras**

## 2. Pendahuluan
Project ini ditujukan bagi **Karyawan Pabrik BSM** yang mengalami kesulitan dalam melacak status pesanan beras yang masuk secara manual. Aplikasi ini membantu karyawan untuk **memantau, menyaring, dan memperbarui status pesanan** dengan lebih cepat dan terpusat melalui aplikasi bergerak.

## 3. Metodologi

### 3.1 Kebutuhan
Kebutuhan didasarkan pada proses bisnis penjualan beras. Prioritas utama (Must-have) adalah melihat daftar pesanan dan memperbarui status. Prioritas kedua (Should-have) adalah memfilter daftar berdasarkan status.

### 3.2 Rancangan dan Keputusan Teknis
- **Responsive Layout:** Untuk memenuhi kebutuhan kenyamanan pengguna di layar HP maupun Web, saya memilih menggunakan `LayoutBuilder`. Konsekuensinya, kode UI memiliki dua kondisi (Row untuk Desktop, ListView untuk Mobile).
- **State Management Sederhana:** Untuk sinkronisasi data antar halaman, saya memilih menggunakan `Navigator.pop` yang mengembalikan objek yang diperbarui. Konsekuensinya, jika aplikasi menjadi lebih besar, kita harus bermigrasi ke Provider/Bloc.

### 3.3 Implementasi
Implementasi dilakukan menggunakan Flutter dengan struktur folder yang memisahkan Model (`Pesanan`, `StatusPesanan`), UI (Daftar & Detail), dan Widget kustom (`_LabelStatus`).

## 4. Hasil

### Pemetaan Kebutuhan ke Implementasi
| ID | Kebutuhan | Fitur/Halaman | Status | Bukti |
|:---|:----------|:--------------|:-------|:------|
| F-01 | Melihat seluruh pesanan | Halaman Daftar Pesanan | Selesai | `tc-01-desktop.png` |
| F-02 | Menyaring pesanan | Filter Chip | Selesai | `tc-02-mobile.png` |
| F-03 | Memperbarui status pesanan | Tombol di Halaman Detail | Selesai | `tc-03-test-terminal.png` |

### Hasil Pengujian
| ID Test | Skenario | Hasil yang diharapkan | Hasil aktual | Status |
|:--------|:---------|:----------------------|:-------------|:------|
| TC-01 | Buka halaman daftar | Menampilkan 4 pesanan mock | 4 pesanan tampil | Lulus |
| TC-02 | Filter "Diproses" | Menampilkan 2 pesanan (Rani & Ibu Siti) | 2 pesanan tampil | Lulus |
| TC-03 | Klik "Tandai Selesai" | Status di daftar berubah | Status berubah jadi Selesai | Lulus |

## 5. Pembahasan
Pada pengujian TC-01 hingga TC-03, hasil aktual **sesuai** dengan harapan karena logika sinkronisasi state menggunakan `await Navigator.push` berjalan dengan baik. Kendala yang ditemukan adalah build APK gagal karena tidak adanya Android SDK di laptop, sehingga tindak lanjutnya adalah memaksimalkan pengujian pada target Web (Chrome).

## 6. Kesimpulan
- **Ketercapaian CPMK:** Solusi mobile berhasil dihasilkan dengan fitur lengkap dan lolos pengujian.
- **Batasan:** Data masih statis (belum ada backend) dan belum ada build APK.
- **Refleksi:** Kontribusi saya mencakup seluruh pembuatan aplikasi, dari UI hingga testing. Dari hasil pengujian, saya menyadari pentingnya responsivitas UI di berbagai perangkat. Pengembangan berikutnya yang perlu diprioritaskan adalah integrasi dengan REST API sesungguhnya.