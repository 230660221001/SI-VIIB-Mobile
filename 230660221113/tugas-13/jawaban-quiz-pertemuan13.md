# Quiz Pertemuan 13 — Testing, Debugging, dan Perbaikan

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 13  
**CPMK:** CPMK-4

---

## Soal 1 — Test Case

Komponen utama test case meliputi:

1. **ID:** Kode atau identitas untuk setiap pengujian.
2. **Scenario:** Skenario yang akan diuji.
3. **Initial Condition:** Kondisi awal sebelum pengujian dilakukan.
4. **Steps:** Langkah-langkah untuk menjalankan pengujian.
5. **Expected Result:** Hasil yang seharusnya terjadi.
6. **Actual Result:** Hasil nyata yang diperoleh setelah pengujian.
7. **Status:** Keterangan apakah pengujian berhasil atau gagal.

Perbedaan expected result dan actual result adalah expected result merupakan hasil yang diharapkan sesuai kebutuhan aplikasi, sedangkan actual result merupakan hasil nyata yang diperoleh setelah pengujian dilakukan.

## Soal 2 — Jenis Testing

Perbedaan jenis-jenis testing adalah:

1. **Static Analysis:** Pemeriksaan kode program tanpa menjalankan aplikasi. Contohnya menggunakan perintah `flutter analyze` untuk menemukan kesalahan atau peringatan pada kode.
2. **Unit Test:** Pengujian bagian kecil dari program, seperti fungsi atau model data, untuk memastikan hasilnya sesuai harapan.
3. **Widget Test:** Pengujian komponen antarmuka Flutter, seperti tombol, teks, dan form, untuk memastikan widget berfungsi dengan benar.
4. **Integration Test:** Pengujian beberapa bagian aplikasi secara bersamaan untuk memastikan fitur dan alur aplikasi dapat bekerja dengan baik.
5. **Manual Functional Test:** Pengujian yang dilakukan secara langsung dengan menjalankan aplikasi dan mencoba fitur-fiturnya.

## Soal 3 — Widget Test

Fungsi beberapa perintah dalam widget test Flutter adalah:

- **`pumpWidget`**: Menampilkan widget atau aplikasi yang akan diuji ke dalam lingkungan pengujian.
- **`find`**: Mencari elemen widget tertentu, seperti teks, tombol, atau ikon.
- **`tap`**: Melakukan simulasi tindakan menekan atau mengetuk widget.
- **`pump`**: Memperbarui tampilan setelah terjadi perubahan atau interaksi pada widget.
- **`expect`**: Memeriksa apakah hasil pengujian sesuai dengan kondisi yang diharapkan.

Contohnya, ketika tombol ditekan, `expect` digunakan untuk memastikan bahwa teks atau tampilan yang diharapkan benar-benar muncul.

## Soal 4 — Debugging

Langkah debugging untuk menemukan penyebab tombol simpan menghasilkan dua data ketika ditekan dua kali adalah:

1. Mengulang masalah dengan menekan tombol simpan dua kali dan memastikan bahwa data benar-benar tersimpan sebanyak dua kali.
2. Memeriksa kode pada fungsi tombol simpan, terutama apakah terdapat pemanggilan fungsi penyimpanan lebih dari satu kali.
3. Memeriksa apakah proses penyimpanan sebelumnya masih berjalan ketika tombol ditekan kembali.
4. Memeriksa log atau output program untuk mengetahui urutan proses penyimpanan.
5. Menambahkan pengaman agar tombol tidak dapat ditekan kembali selama proses penyimpanan berlangsung.
6. Menguji kembali dengan menekan tombol beberapa kali untuk memastikan data hanya tersimpan satu kali.

Contoh solusi teknis menggunakan variabel `isSubmitting`:

```dart
bool isSubmitting = false;

Future<void> simpanData() async {
  if (isSubmitting) return;

  setState(() {
    isSubmitting = true;
  });

  try {
    await prosesSimpanData();
  } finally {
    if (mounted) {
      setState(() {
        isSubmitting = false;
      });
    }
  }
}
```

Dengan cara tersebut, proses penyimpanan yang sedang berjalan tidak akan dijalankan kembali akibat penekanan tombol berulang.

## Soal 5 — Regresi

Regression testing atau pengujian regresi dilakukan untuk memastikan bahwa perbaikan bug tidak menyebabkan fitur lain yang sebelumnya berjalan dengan baik menjadi bermasalah.

Contohnya pada form pengajuan FasKampus, sebelumnya terdapat kesalahan ketika pengguna menekan tombol simpan berkali-kali sehingga data dapat tersimpan lebih dari satu kali. Setelah diperbaiki dengan menambahkan pengaman `isSubmitting`, pengujian harus dijalankan kembali untuk memastikan:

- Data hanya tersimpan satu kali.
- Form tetap dapat menerima input yang valid.
- Validasi input kosong tetap berjalan.
- Pesan berhasil menyimpan data tetap muncul.
- Tombol dapat digunakan kembali setelah proses penyimpanan selesai.

Dengan pengujian regresi, kita dapat memastikan perbaikan tidak merusak fungsi aplikasi yang sudah berjalan.

## Soal 6 — Integritas Testing

Menghapus assertion atau mengubah expected result hanya agar test menjadi lulus merupakan praktik yang salah karena hasil pengujian tidak lagi menggambarkan kondisi aplikasi yang sebenarnya.

Assertion digunakan untuk memastikan program menghasilkan sesuatu sesuai kebutuhan. Jika assertion dihapus atau expected result diubah tanpa alasan teknis yang benar, kesalahan pada aplikasi bisa saja tidak terdeteksi.

Pengujian seharusnya dilakukan secara jujur berdasarkan hasil yang sebenarnya, bukan sekadar mengejar status lulus. Dengan demikian, kualitas dan keandalan aplikasi dapat tetap terjaga.

---

**Catatan:** Contoh pada soal 4 dan 5 merupakan ilustrasi solusi untuk masalah duplikasi penyimpanan, bukan klaim bahwa bug tersebut sudah ditemukan dan diperbaiki pada proyek FasKampus.