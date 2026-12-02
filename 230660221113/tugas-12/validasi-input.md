# Validasi Input — FasKampus

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 12 — Validasi dan Keamanan Praktis  
**CPMK:** CPMK-4  
**Project:** FasKampus

## 1. Tujuan

Validasi input digunakan untuk memastikan data pengajuan peminjaman fasilitas sudah diisi dengan benar sebelum diteruskan ke proses penyimpanan lokal atau dikirim melalui REST API.

Validasi pada aplikasi Flutter berfungsi memberikan feedback kepada pengguna apabila terdapat input yang tidak sesuai. Pemeriksaan pada server tetap diperlukan untuk memastikan data memenuhi aturan bisnis sebelum diproses.

## 2. Tabel Validasi Input

| Input | Aturan client | Pemeriksaan server | Pesan error |
|:------|:--------------|:-------------------|:------------|
| Fasilitas | Wajib memilih salah satu fasilitas yang tersedia | Memastikan fasilitas terdaftar dan dapat dipinjam | Pilih fasilitas yang akan dipinjam. |
| Tanggal peminjaman | Wajib diisi dan tidak boleh sebelum tanggal hari ini | Memeriksa format tanggal, periode peminjaman, dan ketersediaan fasilitas | Tanggal peminjaman tidak valid. |
| Jam mulai | Wajib diisi dengan format waktu yang benar | Memeriksa format dan aturan waktu peminjaman | Jam mulai wajib diisi dengan benar. |
| Jam selesai | Wajib diisi dan harus lebih akhir daripada jam mulai | Memeriksa urutan waktu dan bentrokan jadwal | Jam selesai harus lebih akhir daripada jam mulai. |
| Tujuan kegiatan | Wajib diisi, minimal 5 karakter dan maksimal 200 karakter | Memeriksa tipe, panjang, dan aturan isi data | Tujuan harus berisi 5–200 karakter. |
| Lampiran dokumen | Format PDF, DOC, atau DOCX dan ukuran maksimal 5 MB | Memeriksa tipe file, ukuran, dan isi file sebelum diterima | Format atau ukuran lampiran tidak sesuai. |

**Catatan:** Kolom pemeriksaan server merupakan aturan yang perlu diterapkan apabila FasKampus menggunakan backend khusus. Pemeriksaan tersebut belum dapat dibuktikan pada API simulasi yang digunakan saat ini.

## 3. Penerapan Validasi pada Flutter

Validasi diterapkan menggunakan `Form`, `GlobalKey<FormState>`, dan `TextFormField` dengan fungsi `validator`.

Beberapa contoh aturan validasi yang digunakan adalah sebagai berikut.

### 3.1 Validasi Tujuan Kegiatan

```dart
validator: (value) {
  final tujuan = value?.trim() ?? '';

  if (tujuan.isEmpty) {
    return 'Tujuan peminjaman wajib diisi.';
  }

  if (tujuan.length < 5) {
    return 'Tujuan minimal 5 karakter.';
  }

  if (tujuan.length > 200) {
    return 'Tujuan maksimal 200 karakter.';
  }

  return null;
},
```

Validasi tersebut memastikan tujuan kegiatan tidak kosong, memiliki minimal 5 karakter, dan tidak melebihi 200 karakter.

### 3.2 Validasi Jam Selesai

```dart
validator: (value) {
  if (_jamSelesai == null || value == null || value.isEmpty) {
    return 'Jam selesai wajib dipilih.';
  }

  if (_jamMulai != null &&
      _menit(_jamSelesai!) <= _menit(_jamMulai!)) {
    return 'Jam selesai harus setelah jam mulai.';
  }

  return null;
},
```

Validasi tersebut memastikan jam selesai tidak sama atau lebih awal daripada jam mulai.

### 3.3 Validasi Form Sebelum Dikirim

```dart
if (!(_formKey.currentState?.validate() ?? false)) {
  return;
}
```

Pemeriksaan ini digunakan sebelum data diteruskan. Jika terdapat input yang tidak sesuai, proses pengiriman akan dihentikan.

## 4. Validasi Lampiran

FasKampus menggunakan package `file_picker` untuk memilih dokumen persyaratan.

Ketentuan lampiran:

- Format yang diterima adalah PDF, DOC, dan DOCX.
- Ukuran maksimal file adalah 5 MB.
- Pengguna dapat membatalkan pemilihan dokumen.
- Aplikasi memberikan pesan apabila pemilihan dokumen gagal.
- File yang dipilih pada implementasi saat ini belum disimpan secara permanen ke data CRUD.

Pemeriksaan ekstensi dan ukuran pada client belum cukup untuk menjamin keamanan file. Jika kelak menggunakan backend, server juga harus memeriksa tipe dan isi file sebelum menerima lampiran.

## 5. Perbedaan Validasi Client dan Server

**Validasi client** dilakukan pada aplikasi Flutter sebelum data dikirim. Tujuannya mengurangi kesalahan input dan memberikan pesan yang mudah dipahami pengguna.

**Validasi server** dilakukan oleh backend sebelum data diproses. Pemeriksaan ini tetap diperlukan karena request dapat dikirim dari aplikasi atau client lain yang tidak menggunakan validasi Flutter.

Pada kondisi project saat ini, `service_api.dart` menggunakan alamat API placeholder dengan skema HTTPS. Komunikasi dengan backend aktif dan validasi aturan bisnis khusus FasKampus pada server belum dapat diverifikasi.

## 6. Cara Pengujian

Pengujian dilakukan dengan mencoba beberapa kondisi input pada formulir pengajuan.

| No. | Skenario | Hasil yang diharapkan |
|:---:|:---------|:----------------------|
| 1 | Fasilitas tidak dipilih | Form menampilkan pesan bahwa fasilitas wajib dipilih |
| 2 | Tanggal tidak dipilih | Form menampilkan pesan bahwa tanggal wajib dipilih |
| 3 | Jam selesai sama dengan jam mulai | Pengajuan ditolak |
| 4 | Jam selesai lebih awal daripada jam mulai | Pengajuan ditolak |
| 5 | Tujuan kosong | Form menampilkan pesan tujuan wajib diisi |
| 6 | Tujuan kurang dari 5 karakter | Form menampilkan pesan minimal 5 karakter |
| 7 | Tujuan lebih dari 200 karakter | Form menampilkan pesan maksimal 200 karakter |
| 8 | Lampiran menggunakan format yang tidak diizinkan | File tidak diterima oleh pemilih dokumen |
| 9 | Lampiran lebih dari 5 MB | File ditolak oleh validasi ukuran |
| 10 | Pengguna membatalkan pemilihan dokumen | Form tetap dapat digunakan dan data sebelumnya dipertahankan |

### Hasil Pengujian

Pengujian kode dilakukan menggunakan perintah:

```bash
flutter pub get
flutter analyze
flutter run -d chrome
```

Hasil pemeriksaan menunjukkan bahwa project berhasil dijalankan tanpa error pada saat pengujian.

Pengujian skenario input dilakukan melalui formulir aplikasi. Bukti berupa screenshot dapat dilampirkan pada folder tugas apabila diperlukan.

## 7. Kesimpulan

Validasi input pada FasKampus membantu memastikan data pengajuan lebih terstruktur sebelum diproses. Pemeriksaan client memberikan feedback kepada pengguna, sedangkan validasi server tetap diperlukan untuk menjaga aturan bisnis apabila aplikasi sudah menggunakan backend khusus FasKampus.

Penerapan validasi ini merupakan bagian dari upaya meningkatkan kualitas dan keamanan aplikasi, meskipun masih terdapat pengembangan lanjutan yang diperlukan pada sisi server.