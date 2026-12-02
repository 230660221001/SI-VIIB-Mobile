# Pemetaan Kebutuhan dan Keputusan Teknis — RuangAdu

## 1. Pemetaan Kebutuhan ke Implementasi

| ID | Kebutuhan | Fitur atau halaman | Status | Alasan atau catatan |
|:---|:----------|:------------------|:-------|:-------------------|
| F-01 | Pelapor dapat melihat daftar pengaduan fasilitas kampus beserta ringkasan statistik statusnya | `HalamanUtamaTerintegrasi` (`lib/main.dart`) — kartu ringkasan statistik dan daftar kartu pengaduan | Selesai | Menampilkan jumlah `Total`, `Menunggu`, `Diproses`, dan `Selesai` secara real-time dari `PengaduanRepository`. |
| F-02 | Pelapor dapat menyaring daftar pengaduan berdasarkan status penanganan | `HalamanUtamaTerintegrasi` (`lib/main.dart`) — bar filter `ChoiceChip` (`Semua`, `Menunggu`, `Diproses`, `Selesai`) | Selesai | Memudahkan pengguna memantau tiket berdasarkan tahap tindak lanjut tanpa memuat ulang halaman. |
| F-03 | Pelapor dapat membuat laporan kerusakan fasilitas baru dengan validasi input | `HalamanFormPengaduan` (`lib/main.dart`) & `PengaduanValidator` (`lib/validators/pengaduan_validator.dart`) | Selesai | Memvalidasi NIM, email kampus, lokasi ruangan, tanggal format `YYYY-MM-DD`, dan deskripsi minimal 10 karakter sebelum disimpan. |
| F-04 | Pelapor dapat melampirkan foto bukti kerusakan fasilitas | `HalamanFormPengaduan` (`lib/main.dart`) menggunakan `image_picker` dan `PengaduanValidator.validasiLampiranFoto` | Selesai | Mendukung pratinjau gambar (`Image.memory`) serta pembatasan ukuran maksimal `5 MB`. |
| F-05 | Pengguna dapat melihat detail lengkap satu tiket pengaduan | `PanelDetailPengaduan` & `HalamanDetailPengaduan` (`lib/main.dart`) | Selesai | Ditampilkan sebagai halaman terpisah pada layar sempit (`< 720 px`) dan panel berdampingan pada layar lebar (`>= 720 px`). |
| F-06 | Pengelola dapat memperbarui status penanganan tiket pengaduan | `PanelDetailPengaduan` (`lib/main.dart`) & `PengaduanRepository.ubahStatus` | Selesai | Menyediakan tombol perubahan status (`Menunggu`, `Diproses`, `Selesai`) dengan umpan balik `SnackBar`. |
| F-07 | Pengguna dapat menghapus tiket pengaduan dengan konfirmasi | `HalamanUtamaTerintegrasi._hapusPengaduan` (`lib/main.dart`) & `PengaduanRepository.hapusPengaduan` | Selesai | Menampilkan dialog konfirmasi `AlertDialog` untuk mencegah penghapusan tiket secara tidak sengaja. |
| NF-01 | Antarmuka adaptif pada berbagai ukuran layar perangkat | `LayoutBuilder` pada `HalamanUtamaTerintegrasi` (`lib/main.dart`) | Selesai | Beralih otomatis antara tata letak 1 kolom dan 2 kolom pada titik potong lebar `720 px`. |
| NF-02 | Perlindungan otorisasi sesi dan penanganan kegagalan layanan | `SecureSessionTokenStorage` (`lib/services/token_storage_service.dart`) & `KoneksiLayananException` | Sebagian | Validasi sesi aktif dan tampilan keadaan gagal (`Coba Lagi`) sudah berjalan, namun penyimpanan persisten dan koneksi ke server REST API eksternal belum dihubungkan. |

## 2. Diagram Arsitektur Project

Diagram berikut menggambarkan hubungan komponen pada kode sumber **RuangAdu**:

```mermaid
flowchart TB
  subgraph UI["Lapisan Antarmuka (lib/main.dart)"]
    UTAMA["HalamanUtamaTerintegrasi<br>(Daftar, Statistik, Filter)"]
    FORM["HalamanFormPengaduan<br>(Input Laporan & Foto)"]
    DETAIL["HalamanDetailPengaduan /<br>PanelDetailPengaduan"]
  end

  subgraph VALIDATION["Lapisan Validasi (lib/validators/)"]
    VAL["PengaduanValidator<br>(NIM, Email, Lokasi, Tanggal, Foto)"]
  end

  subgraph SERVICE["Lapisan Layanan & Sesi (lib/services/)"]
    REPO["PengaduanRepository<br>(CRUD Tiket & Penanganan Error)"]
    TOKEN["SecureSessionTokenStorage<br>(Verifikasi Sesi Pelapor)"]
  end

  subgraph MODEL["Lapisan Model Data (lib/models/)"]
    MDL["Pengaduan & StatusPengajuan"]
  end

  UTAMA --> REPO
  DETAIL --> REPO
  FORM --> VAL
  FORM --> REPO
  REPO --> TOKEN
  REPO --> MDL