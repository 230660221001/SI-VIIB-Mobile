# Refleksi Tugas 12 — Validasi dan Keamanan Praktis FasKampus

### 1. Risiko keamanan paling penting pada project FasKampus

Menurut saya, risiko yang paling penting adalah data pengajuan yang tidak valid atau tidak sesuai dengan aturan aplikasi. Contohnya, pengguna mengisi tujuan kegiatan terlalu singkat, memilih tanggal yang sudah lewat, memasukkan waktu selesai lebih awal dari waktu mulai, atau mengunggah file yang tidak sesuai ketentuan. Jika tidak diperiksa dengan baik, data tersebut dapat mengganggu proses pengajuan peminjaman fasilitas kampus.

### 2. Cara mengurangi risiko tersebut

Untuk mengurangi risiko tersebut, saya menerapkan validasi pada formulir pengajuan FasKampus. Setiap input penting harus diisi sesuai ketentuan, seperti tujuan kegiatan minimal 5 karakter dan maksimal 200 karakter, tanggal tidak boleh menggunakan tanggal yang sudah lewat, serta jam selesai harus lebih akhir dari jam mulai. Saya juga membatasi jenis lampiran yang dapat dipilih, yaitu PDF, DOC, dan DOCX, dengan ukuran maksimal 5 MB. Selain itu, pesan kesalahan dibuat lebih mudah dipahami agar pengguna mengetahui bagian yang perlu diperbaiki.

### 3. Perbaikan yang masih perlu dilakukan

Menurut saya, FasKampus masih perlu dikembangkan dari sisi keamanan server dan pengelolaan data. Validasi yang saat ini dilakukan pada aplikasi belum cukup karena pengguna masih dapat mengirim data langsung melalui API tanpa melewati validasi pada aplikasi. Oleh karena itu, ke depannya perlu ditambahkan validasi pada sisi server, pemeriksaan isi file lampiran, penggunaan HTTPS, serta pengelolaan autentikasi dan token dengan lebih aman.