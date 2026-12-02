# Bug Report — Tugas 13 FasKampus

## 1. Hasil Pemeriksaan Bug

Berdasarkan pengujian aplikasi FasKampus, belum ditemukan bug yang dapat direproduksi selama skenario pengujian yang telah dilakukan.

Pemeriksaan dilakukan menggunakan Flutter Analyzer, Flutter Test, dan pengujian langsung pada fitur aplikasi.

## 2. Ringkasan Hasil Pengujian

| No. | Pemeriksaan | Hasil |
|---|---|---|
| 1 | Pemeriksaan kode menggunakan `flutter analyze` | Tidak ditemukan masalah |
| 2 | Pengujian halaman utama | Berhasil |
| 3 | Pengujian navigasi ke form peminjaman | Berhasil |
| 4 | Pengujian model data dari JSON | Berhasil |
| 5 | Pengujian nilai default JSON kosong | Berhasil |
| 6 | Pengujian konversi data menjadi JSON | Berhasil |
| 7 | Pengujian fungsi `toString()` | Berhasil |

## 3. Daftar Bug

**Belum ada bug terkonfirmasi.**

| ID Bug | Skenario | Hasil |
|---|---|---|
| - | Belum ditemukan bug yang dapat direproduksi | Tidak ada perbaikan bug yang dilakukan |

## 4. Penyebab dan Perbaikan

Karena belum ditemukan bug yang terkonfirmasi, analisis penyebab dan perbaikan bug belum dapat dilakukan.

Tidak ada perubahan kode yang dilakukan khusus untuk perbaikan bug pada tahap pengujian ini.

## 5. Regression Test

Regression test dilakukan dengan menjalankan kembali pengujian otomatis untuk memastikan fungsi aplikasi tetap berjalan setelah proses pemeriksaan.

Perintah yang digunakan:

```bash
flutter analyze
flutter test
```

Hasil pemeriksaan:

- `flutter analyze`: No issues found!
- `flutter test`: All tests passed!
- Total pengujian otomatis: 6 pengujian berhasil.

## 6. Kesimpulan

Berdasarkan hasil pengujian, aplikasi FasKampus berhasil melewati pemeriksaan kode dan seluruh pengujian otomatis yang telah dibuat. Belum ditemukan bug yang dapat direproduksi selama pemeriksaan. Pengujian lanjutan tetap diperlukan, terutama untuk kondisi server API, pemilihan dokumen, dan berbagai kondisi penggunaan aplikasi yang belum sepenuhnya tercakup dalam pengujian otomatis.