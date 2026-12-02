# Daftar Tindak Lanjut — RuangAdu

Dokumen ini memuat daftar temuan dari hasil pengujian dan pemeriksaan kode **RuangAdu** (`1.0.0-rc.1`) beserta prioritas perbaikannya sebelum pengumpulan akhir UAS pada Pertemuan 16[cite: 28, 29].

## Kriteria Prioritas

| Prioritas | Makna | Target Penyelesaian |
|:----------|:------|:--------------------|
| **Tinggi** | Berdampak langsung pada keberlangsungan data alur utama atau belum terujinya target perangkat mobile utama | Wajib diselesaikan sebelum UAS (Pertemuan 16) |
| **Sedang** | Fitur utama berjalan, namun peningkatan interaksi pengguna diperlukan untuk mencegah kesalahan input | Dijadwalkan sebelum finalisasi UAS |
| **Rendah** | Penyempurnaan kenyamanan antarmuka yang tidak menghambat alur utama aplikasi | Perbaikan lanjutan bila waktu mencukupi |

## Tabel Tindak Lanjut

| No. | Temuan dan bukti | Prioritas | Tindakan perbaikan | Status |
|:---:|:-----------------|:---------:|:-------------------|:------:|
| 1 | **Persistensi data masih bersifat in-memory** — Pada `lib/services/pengaduan_repository.dart`, tiket baru dan perubahan status kembali ke data awal saat aplikasi ditutup atau di-refresh penuh (`catatan-pengujian.md` Bagian 5). | Tinggi | Menghubungkan `PengaduanRepository` dengan penyimpanan lokal persisten (`shared_preferences`) atau endpoint REST API kampus agar riwayat laporan tetap tersimpan lintas sesi. | Belum |
| 2 | **Pengujian pada perangkat fisik / emulator Android belum dijalankan** — Test case `TC-08` pada `catatan-pengujian.md` masih berstatus **Belum diuji** karena pengujian baru dilakukan pada target Web Chrome dan `flutter test`. | Tinggi | Menjalankan `flutter run` pada perangkat fisik Android atau emulator untuk memverifikasi izin galeri/kamera (`image_picker`) serta alur lengkap pada layar ponsel nyata. | Belum |
| 3 | **Input tanggal kejadian masih diketik manual** — Pada `HalamanFormPengaduan` (`lib/main.dart`), pengguna harus mengetik format `YYYY-MM-DD` secara manual sehingga rentan terjadi kesalahan penulisan format tanggal. | Sedang | Menambahkan komponen `showDatePicker` pada kolom tanggal kejadian agar pengguna dapat memilih tanggal langsung dari kalender. | Belum |
| 4 | **Pencarian tiket berdasarkan kata kunci belum tersedia** — Pada `HalamanUtamaTerintegrasi` (`lib/main.dart`), penyaringan daftar baru mendukung filter status (`ChoiceChip`) dan belum memiliki kolom pencarian berdasarkan nama ruangan atau nomor tiket. | Rendah | Menambahkan `TextField` pencarian pada bagian atas daftar pengaduan untuk memudahkan pencarian tiket saat jumlah laporan bertambah banyak. | Belum |