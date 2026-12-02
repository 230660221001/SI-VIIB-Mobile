
import 'package:flutter/material.dart';

import 'form_interaksi.dart';
import 'halaman_api.dart';
import 'halaman_integrasi.dart';

// Warna utama FasKampus.
const Color merahAkademik = Color(0xFFB21F32);
const Color merahGelap = Color(0xFF821526);
const Color latarFasKampus = Color(0xFFF7F7F9);
const Color teksUtama = Color(0xFF242936);
const Color teksSekunder = Color(0xFF777D89);

class HalamanUtama extends StatefulWidget {
  const HalamanUtama({super.key});

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {
  final TextEditingController pencarianController =
      TextEditingController();

  String kataKunci = '';

  final List<Map<String, String>> daftarFasilitas = [
    {
      'nama': 'Aula Kampus',
      'lokasi': 'Gedung Utama',
      'jumlah': '100 orang',
      'kategori': 'Ruangan',
      'deskripsi':
          'Cocok untuk seminar, rapat, dan kegiatan mahasiswa.',
    },
    {
      'nama': 'Ruang Kelas',
      'lokasi': 'Gedung Perkuliahan',
      'jumlah': '40 orang',
      'kategori': 'Ruangan',
      'deskripsi':
          'Dapat digunakan untuk diskusi dan kegiatan akademik.',
    },
    {
      'nama': 'Laboratorium',
      'lokasi': 'Gedung Laboratorium',
      'jumlah': '30 orang',
      'kategori': 'Ruangan',
      'deskripsi':
          'Digunakan untuk praktikum dan kegiatan pembelajaran.',
    },
  ];

  // Filter pencarian fasilitas.
  List<Map<String, String>> get fasilitasTersaring {
    if (kataKunci.isEmpty) {
      return daftarFasilitas;
    }

    return daftarFasilitas.where((fasilitas) {
      final nama = fasilitas['nama']!.toLowerCase();
      final lokasi = fasilitas['lokasi']!.toLowerCase();
      final kategori = fasilitas['kategori']!.toLowerCase();

      return nama.contains(kataKunci) ||
          lokasi.contains(kataKunci) ||
          kategori.contains(kataKunci);
    }).toList();
  }

  @override
  void dispose() {
    pencarianController.dispose();
    super.dispose();
  }

  // Menentukan ikon fasilitas.
  IconData _ikonFasilitas(String nama) {
    switch (nama) {
      case 'Aula Kampus':
        return Icons.meeting_room;
      case 'Ruang Kelas':
        return Icons.class_;
      case 'Laboratorium':
        return Icons.computer;
      default:
        return Icons.apartment;
    }
  }

  // Membuka form pengajuan.
  void _bukaFormPengajuan(
    BuildContext context, {
    Map<String, String>? fasilitasAwal,
  }) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FormInteraksi(
          daftarFasilitas: daftarFasilitas,
          fasilitasAwal: fasilitasAwal,
          onSimpan: (pengajuan) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text(
                    'Pengajuan ${pengajuan.namaFasilitas} '
                    'berhasil diteruskan.',
                  ),
                  backgroundColor: Colors.green,
                ),
              );
          },
        ),
      ),
    );
  }

  // Membuka halaman API.
  void _bukaHalamanApi(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const HalamanApi(),
      ),
    );
  }

  // Membuka halaman integrasi.
  void _bukaHalamanIntegrasi(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const HalamanIntegrasi(),
      ),
    );
  }

  // Informasi aplikasi.
  void _tampilkanInformasi(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'FasKampus',
      applicationVersion: '1.0.0',
      applicationIcon: const Icon(
        Icons.account_balance,
        color: merahAkademik,
        size: 40,
      ),
      children: const [
        Text(
          'FasKampus merupakan aplikasi untuk membantu '
          'mahasiswa mengajukan peminjaman fasilitas kampus '
          'secara lebih mudah dan terorganisir.',
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final fasilitas = fasilitasTersaring;

    return Scaffold(
      backgroundColor: latarFasKampus,
      appBar: AppBar(
        backgroundColor: merahAkademik,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Row(
          children: [
            Icon(Icons.account_balance, size: 25),
            SizedBox(width: 10),
            Text(
              'FasKampus',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Halaman API',
            icon: const Icon(Icons.cloud_outlined),
            onPressed: () => _bukaHalamanApi(context),
          ),
          IconButton(
            tooltip: 'Halaman Integrasi',
            icon: const Icon(
              Icons.integration_instructions_outlined,
            ),
            onPressed: () => _bukaHalamanIntegrasi(context),
          ),
          IconButton(
            tooltip: 'Informasi Aplikasi',
            icon: const Icon(Icons.info_outline),
            onPressed: () => _tampilkanInformasi(context),
          ),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Selamat Datang di',
                style: TextStyle(
                  color: teksSekunder,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                'FasKampus',
                style: TextStyle(
                  color: merahAkademik,
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Ajukan peminjaman fasilitas kampus dengan '
                'lebih mudah, praktis, dan terorganisir.',
                style: TextStyle(
                  color: teksSekunder,
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 25),

              // Banner informasi.
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: merahAkademik,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Fasilitas Kampus',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'Temukan fasilitas yang sesuai '
                            'dengan kebutuhan kegiatanmu.',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 10),
                    Icon(
                      Icons.apartment,
                      color: Colors.white,
                      size: 48,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),

              const Text(
                'Daftar Fasilitas',
                style: TextStyle(
                  color: teksUtama,
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),

              // Pencarian fasilitas.
              TextField(
                controller: pencarianController,
                onChanged: (nilai) {
                  setState(() {
                    kataKunci = nilai.toLowerCase().trim();
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Cari nama atau lokasi fasilitas...',
                  prefixIcon: const Icon(
                    Icons.search,
                    color: merahAkademik,
                  ),
                  suffixIcon: kataKunci.isNotEmpty
                      ? IconButton(
                          tooltip: 'Hapus pencarian',
                          icon: const Icon(Icons.close),
                          onPressed: () {
                            pencarianController.clear();
                            setState(() {
                              kataKunci = '';
                            });
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 15,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: Colors.grey.shade200,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: merahAkademik,
                      width: 1.5,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 18),

              // Daftar kartu fasilitas.
              if (fasilitas.isEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Column(
                    children: [
                      Icon(
                        Icons.search_off,
                        size: 45,
                        color: teksSekunder,
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Fasilitas tidak ditemukan',
                        style: TextStyle(
                          color: teksUtama,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Coba gunakan kata kunci pencarian lain.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: teksSekunder,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                )
              else
                ...fasilitas.map((item) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _KartuFasilitas(
                      nama: item['nama']!,
                      lokasi: item['lokasi']!,
                      jumlah: item['jumlah']!,
                      deskripsi: item['deskripsi']!,
                      ikon: _ikonFasilitas(item['nama']!),
                      onTap: () {
                        _bukaFormPengajuan(
                          context,
                          fasilitasAwal: item,
                        );
                      },
                    ),
                  );
                }),

              const SizedBox(height: 25),

              // Tombol pengajuan.
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => _bukaFormPengajuan(context),
                  icon: const Icon(Icons.add),
                  label: const Text('Ajukan Peminjaman'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: merahAkademik,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              const Center(
                child: Text(
                  'FasKampus - Sistem Informasi',
                  style: TextStyle(
                    color: teksSekunder,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Widget kartu fasilitas.
class _KartuFasilitas extends StatelessWidget {
  final String nama;
  final String lokasi;
  final String jumlah;
  final String deskripsi;
  final IconData ikon;
  final VoidCallback onTap;

  const _KartuFasilitas({
    required this.nama,
    required this.lokasi,
    required this.jumlah,
    required this.deskripsi,
    required this.ikon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 1,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: merahAkademik.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  ikon,
                  color: merahAkademik,
                  size: 27,
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      nama,
                      style: const TextStyle(
                        color: teksUtama,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          size: 14,
                          color: teksSekunder,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            lokasi,
                            style: const TextStyle(
                              color: teksSekunder,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        const Icon(
                          Icons.people_outline,
                          size: 14,
                          color: teksSekunder,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          jumlah,
                          style: const TextStyle(
                            color: teksSekunder,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      deskripsi,
                      style: const TextStyle(
                        color: teksSekunder,
                        fontSize: 12,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.green.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'Tersedia',
                        style: TextStyle(
                          color: Colors.green.shade700,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 5),
              const Icon(
                Icons.arrow_forward_ios,
                size: 15,
                color: teksSekunder,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
