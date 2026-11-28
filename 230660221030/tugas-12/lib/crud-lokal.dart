import 'package:web/web.dart' as web;
import 'dart:js_interop';
import 'package:file_picker/file_picker.dart';
import 'services/dokumen-service.dart';
import 'services/penyimpanan-dokumen-buku.dart';
import 'services/penyimpanan-data-buku.dart';
import 'dart:typed_data';
import 'services/foto-buku-service.dart';
import 'services/penyimpanan-foto-buku.dart';
import 'package:flutter/material.dart';
import 'halaman-api.dart' as halaman_api;
import 'halaman-interaksi.dart' as halaman_integrasi;


void main() {
  runApp(const PustakaKuApp());
}

// ======================================================
// MODEL DATA
// ======================================================


class Buku {
  final String id;
  final String judul;
  final String penulis;
  final String deskripsi;
  final int stok;
  final String? dokumenNama;

  const Buku({
    required this.id,
    required this.judul,
    required this.penulis,
    required this.deskripsi,
    required this.stok,
    this.dokumenNama,
  });

  bool get tersedia => stok > 0;
}


class Peminjaman {
  final String id;
  final String nama;
  final String nim;
  final String judulBuku;
  final DateTime tanggal;
  final String status;

  const Peminjaman({
    required this.id,
    required this.nama,
    required this.nim,
    required this.judulBuku,
    required this.tanggal,
    required this.status,
  });
}

// ======================================================
// APLIKASI UTAMA DAN TEMA
// ======================================================

class PustakaKuApp extends StatelessWidget {
  const PustakaKuApp({super.key});

  @override
  Widget build(BuildContext context) {
    const hijau = Color(0xFF315C50);

    return MaterialApp(
      title: 'PustakaKu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: hijau,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F5EF),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFF303A35),
          elevation: 0,
          centerTitle: false,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: hijau,
          foregroundColor: Colors.white,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFE1E6E1)),
          ),
        ),
      ),
      home: const DaftarPeminjamanScreen(),
    );
  }
}

// ======================================================
// HALAMAN DASHBOARD
// ======================================================

class DaftarPeminjamanScreen extends StatefulWidget {
  const DaftarPeminjamanScreen({super.key});

  @override
  State<DaftarPeminjamanScreen> createState() =>
      _DaftarPeminjamanScreenState();
}

class _DaftarPeminjamanScreenState
    extends State<DaftarPeminjamanScreen> {
  final List<Peminjaman> daftarPeminjaman = [];

 final List<Buku> daftarBuku = [
  const Buku(
    id: 'BUKU001',
    judul: 'Dasar-Dasar Pemrograman',
    penulis: 'Fajar Ramadhan',
    deskripsi: 'Buku pengantar konsep dasar pemrograman dan algoritma.',
    stok: 3,
  ),
  const Buku(
    id: 'BUKU002',
    judul: 'Pengembangan Aplikasi Flutter',
    penulis: 'Nadia Putri',
    deskripsi: 'Buku pengantar untuk membangun aplikasi menggunakan Flutter.',
    stok: 2,
  ),
  const Buku(
    id: 'BUKU003',
    judul: 'Sistem Informasi Manajemen',
    penulis: 'Dewi Anggraini',
    deskripsi: 'Buku mengenai pemanfaatan sistem informasi dalam organisasi.',
    stok: 0,
  ),
  const Buku(
    id: 'BUKU004',
    judul: 'Konsep Basis Data',
    penulis: 'Dimas Saputra',
    deskripsi: 'Buku pengantar tabel, relasi, dan pengelolaan basis data.',
    stok: 5,
  ),
];

  final FotoBukuService _fotoService = FotoBukuService();
  final PenyimpananFotoBuku _penyimpananFoto = PenyimpananFotoBuku();
  final PenyimpananDataBuku _penyimpananDataBuku =
      PenyimpananDataBuku();

@override
void initState() {
  super.initState();
  muatDataBuku();
}

// Memuat data buku dari IndexedDB
Future<void> muatDataBuku() async {
  try {
    final data = await _penyimpananDataBuku.ambilSemuaBuku();

    // Jika database masih kosong, simpan data buku awal
    if (data.isEmpty) {
      await simpanDataBuku();
      return;
    }

    if (!mounted) return;

    setState(() {
      daftarBuku
        ..clear()
        ..addAll(
          data.map(
            (item) => Buku(
              id: item['id'] as String,
              judul: item['judul'] as String,
              penulis: item['penulis'] as String,
              deskripsi: item['deskripsi'] as String,
              stok: item['stok'] as int,
              dokumenNama: item['dokumenNama'] as String?,
            ),
          ),
        );
    });
  } catch (e) {
    debugPrint('Gagal memuat data buku: $e');
  }
}

// Menyimpan data buku ke IndexedDB
Future<void> simpanDataBuku() async {
  final data = daftarBuku.map((buku) {
    return {
      'id': buku.id,
      'judul': buku.judul,
      'penulis': buku.penulis,
      'deskripsi': buku.deskripsi,
      'stok': buku.stok,
      'dokumenNama': buku.dokumenNama,
    };
  }).toList();

  await _penyimpananDataBuku.simpanSemuaBuku(data);
}
  Future<void> hapusBuku(Buku buku) async {
  try {
    await _penyimpananFoto.hapusFoto(buku.id);

    final penyimpananDokumen = PenyimpananDokumenBuku();
    await penyimpananDokumen.hapusDokumen(buku.id);

    setState(() {
      daftarBuku.removeWhere((item) => item.id == buku.id);
    });

    await simpanDataBuku();

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Buku berhasil dihapus.'),
      ),
    );
  } catch (e) {
    debugPrint('Gagal menghapus buku: $e');

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Buku gagal dihapus. Silakan coba kembali.'),
      ),
    );
  }
}
  // ====================================================
// INTEGRASI FOTO BUKU
// ====================================================


Future<void> pilihFotoBuku(Buku buku) async {
  try {
    final foto = await _fotoService.pilihDariGaleri();

    // Jika pengguna membatalkan pemilihan
    if (foto == null) return;

    // Membaca foto menjadi bytes
    final bytes = await foto.readAsBytes();

    // Menyimpan foto ke IndexedDB
    await _penyimpananFoto.simpanFoto(buku.id, bytes);

    if (!mounted) return;

    setState(() {});

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Foto buku berhasil disimpan.'),
      ),
    );
  } catch (e) {
    debugPrint('Gagal menyimpan foto: $e');

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Foto gagal disimpan. Silakan coba kembali.',
        ),
      ),
    );
  }
}

  String formatTanggal(DateTime tanggal) {
    return '${tanggal.day.toString().padLeft(2, '0')}/'
        '${tanggal.month.toString().padLeft(2, '0')}/'
        '${tanggal.year}';
  }

  int get totalStok =>
      daftarBuku.fold(0, (jumlah, buku) => jumlah + buku.stok);

  int get jumlahTersedia =>
      daftarBuku.where((buku) => buku.tersedia).length;

  // ====================================================
  // CREATE: TAMBAH PEMINJAMAN
  // ====================================================

  Future<void> tambahPeminjaman() async {
    final hasil = await showDialog<Peminjaman>(
      context: context,
      builder: (context) => FormPeminjamanDialog(
        daftarBuku: daftarBuku,
      ),
    );

    if (hasil == null) return;

    setState(() {
      daftarPeminjaman.add(hasil);
    });

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Data peminjaman berhasil ditambahkan.'),
      ),
    );
  }

  // ====================================================
  // UPDATE: UBAH STATUS PEMINJAMAN
  // ====================================================

  Future<void> ubahStatus(Peminjaman peminjaman) async {
    String statusBaru = peminjaman.status;

    final hasil = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Ubah Status Peminjaman'),
              content: DropdownButtonFormField<String>(
                value: statusBaru,
                decoration: const InputDecoration(
                  labelText: 'Pilih Status',
                ),
                items: const [
                  DropdownMenuItem(
                    value: 'Diproses',
                    child: Text('Diproses'),
                  ),
                  DropdownMenuItem(
                    value: 'Disetujui',
                    child: Text('Disetujui'),
                  ),
                  DropdownMenuItem(
                    value: 'Ditolak',
                    child: Text('Ditolak'),
                  ),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setDialogState(() {
                      statusBaru = value;
                    });
                  }
                },
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Batal'),
                ),
                ElevatedButton(
                  onPressed: () =>
                      Navigator.pop(dialogContext, statusBaru),
                  child: const Text('Simpan'),
                ),
              ],
            );
          },
        );
      },
    );

    if (hasil == null) return;

    final index = daftarPeminjaman.indexWhere(
      (item) => item.id == peminjaman.id,
    );

    if (index == -1) return;

    setState(() {
      daftarPeminjaman[index] = Peminjaman(
        id: peminjaman.id,
        nama: peminjaman.nama,
        nim: peminjaman.nim,
        judulBuku: peminjaman.judulBuku,
        tanggal: peminjaman.tanggal,
        status: hasil,
      );
    });

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Status peminjaman berhasil diperbarui.'),
      ),
    );
  }

  // ====================================================
  // DELETE: HAPUS PEMINJAMAN
  // ====================================================

  Future<void> hapusPeminjaman(Peminjaman peminjaman) async {
    final konfirmasi = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Hapus Peminjaman?'),
          content: Text(
            'Apakah data peminjaman ${peminjaman.nama} untuk buku '
            '"${peminjaman.judulBuku}" akan dihapus?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );

    if (konfirmasi != true) return;

    setState(() {
      daftarPeminjaman.removeWhere(
        (item) => item.id == peminjaman.id,
      );
    });

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Data peminjaman berhasil dihapus.'),
      ),
    );
  }

  // ====================================================
  // KOMPONEN KARTU RINGKASAN
  // ====================================================

  Widget kartuRingkasan({
    required String judul,
    required String angka,
    required String keterangan,
    required IconData ikon,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: const Color(0xFFDCE8DF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(ikon, color: const Color(0xFF315C50)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    angka,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF315C50),
                    ),
                  ),
                  Text(
                    judul,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    keterangan,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ====================================================
  // KOMPONEN KARTU BUKU
  // ====================================================

 Widget kartuBuku(Buku buku) {
  return Card(
    clipBehavior: Clip.antiAlias,
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              FutureBuilder<Uint8List?>(
                future: _penyimpananFoto.ambilFoto(buku.id),
                builder: (context, snapshot) {
                  final foto = snapshot.data;

                  return Container(
                    height: 105,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xFFDCE8DF),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: foto != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.memory(
                              foto,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          )
                        : const Icon(
                            Icons.menu_book_rounded,
                            size: 48,
                            color: Color(0xFF315C50),
                          ),
                  );
                },
              ),
              Positioned(
                right: 6,
                top: 6,
                child: IconButton(
                  tooltip: 'Tambah atau ganti foto',
                  onPressed: () => pilihFotoBuku(buku),
                  icon: const Icon(
                    Icons.camera_alt,
                    color: Colors.white,
                  ),
                  style: IconButton.styleFrom(
                    backgroundColor: const Color(0xFF315C50),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            buku.judul,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            buku.penulis,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
          const Spacer(),
          Row(
            children: [
              Icon(
                buku.tersedia ? Icons.check_circle : Icons.cancel,
                size: 15,
                color: buku.tersedia ? Colors.green : Colors.red,
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  buku.tersedia
                      ? 'Stok ${buku.stok}'
                      : 'Tidak tersedia',
                  style: TextStyle(
                    fontSize: 12,
                    color: buku.tersedia ? Colors.green : Colors.red,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

  // ====================================================
  // KOMPONEN DAFTAR PEMINJAMAN
  // ====================================================

  Color warnaStatus(String status) {
    switch (status) {
      case 'Disetujui':
        return Colors.green;
      case 'Ditolak':
        return Colors.red;
      default:
        return Colors.orange;
    }
  }

  Widget daftarPeminjamanWidget() {
    if (daftarPeminjaman.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Column(
          children: [
            Icon(
              Icons.inbox_outlined,
              size: 42,
              color: Colors.grey,
            ),
            SizedBox(height: 8),
            Text(
              'Belum ada data peminjaman',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return Column(
      children: daftarPeminjaman.map((peminjaman) {
        final warna = warnaStatus(peminjaman.status);

        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const CircleAvatar(
                      backgroundColor: Color(0xFFDCE8DF),
                      child: Icon(
                        Icons.person_outline,
                        color: Color(0xFF315C50),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            peminjaman.nama,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'NIM: ${peminjaman.nim}',
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    PopupMenuButton<String>(
                      onSelected: (pilihan) {
                        if (pilihan == 'ubah') {
                          ubahStatus(peminjaman);
                        } else if (pilihan == 'hapus') {
                          hapusPeminjaman(peminjaman);
                        }
                      },
                      itemBuilder: (context) => const [
                        PopupMenuItem(
                          value: 'ubah',
                          child: Text('Ubah Status'),
                        ),
                        PopupMenuItem(
                          value: 'hapus',
                          child: Text('Hapus'),
                        ),
                      ],
                    ),
                  ],
                ),
                const Divider(height: 22),
                Text(
                  peminjaman.judulBuku,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      Icons.calendar_today_outlined,
                      size: 14,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      formatTanggal(peminjaman.tanggal),
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: warna.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        peminjaman.status,
                        style: TextStyle(
                          color: warna,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  // ====================================================
  // NAVIGASI
  // ====================================================

 

void bukaKatalog() {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => KatalogScreen(
        daftarBuku: daftarBuku,
        penyimpananFoto: _penyimpananFoto,
        onPilihFoto: pilihFotoBuku,
        onTambahBuku: (bukuBaru) async {
          setState(() {
            daftarBuku.add(bukuBaru);
          });

          await simpanDataBuku();
        },
        onHapusBuku: hapusBuku,
      ),
    ),
  ).then((_) {
    if (mounted) {
      setState(() {});
    }
  });
}


  void bukaDataApi() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const halaman_api.HalamanApi(),
      ),
    );
  }

  void bukaIntegrasiApi() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const halaman_integrasi.HalamanIntegrasi(),
      ),
    );
  }

  // ====================================================
  // TAMPILAN UTAMA
  // ====================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                color: const Color(0xFFDCE8DF),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.local_library_outlined,
                color: Color(0xFF315C50),
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              'PustakaKu',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Katalog Buku',
            onPressed: bukaKatalog,
            icon: const Icon(Icons.library_books_outlined),
          ),
          PopupMenuButton<String>(
            tooltip: 'Menu lainnya',
            onSelected: (value) {
              if (value == 'api') {
                bukaDataApi();
              } else if (value == 'integrasi') {
                bukaIntegrasiApi();
              }
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: 'api',
                child: Text('Data API Tugas 9'),
              ),
              PopupMenuItem(
                value: 'integrasi',
                child: Text('Integrasi API Tugas 10'),
              ),
            ],
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final lebar = constraints.maxWidth;
          final jumlahKolom = lebar >= 900
              ? 4
              : lebar >= 600
                  ? 3
                  : 2;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // BAGIAN SAMBUTAN
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: const Color(0xFF315C50),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Selamat Datang di PustakaKu',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 21,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  'Temukan buku dan kelola peminjaman '
                                  'dengan lebih mudah.',
                                  style: TextStyle(
                                    color: Color(0xFFE5EEE8),
                                    height: 1.5,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                FilledButton.tonal(
                                  style: FilledButton.styleFrom(
                                    backgroundColor: const Color(0xFFF7F5EF),
                                    foregroundColor: const Color(0xFF315C50),
                                  ),
                                  onPressed: bukaKatalog,
                                  child: const Text('Lihat Katalog'),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Icon(
                            Icons.menu_book_rounded,
                            size: 76,
                            color: Color(0xFFDCE8DF),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 26),

                    // RINGKASAN
                    const Text(
                      'Ringkasan Perpustakaan',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF303A35),
                      ),
                    ),
                    const SizedBox(height: 12),
                    LayoutBuilder(
                      builder: (context, ukuran) {
                        final lebarKartu = ukuran.maxWidth >= 600
                            ? (ukuran.maxWidth - 12) / 2
                            : ukuran.maxWidth;

                        return Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: [
                            SizedBox(
                              width: lebarKartu,
                              child: kartuRingkasan(
                                judul: 'Total Stok Buku',
                                angka: '$totalStok',
                                keterangan: 'Jumlah seluruh eksemplar',
                                ikon: Icons.menu_book_outlined,
                              ),
                            ),
                            SizedBox(
                              width: lebarKartu,
                              child: kartuRingkasan(
                                judul: 'Jenis Buku Tersedia',
                                angka: '$jumlahTersedia',
                                keterangan: 'Judul dengan stok tersedia',
                                ikon: Icons.library_books_outlined,
                              ),
                            ),
                          ],
                        );
                      },
                    ),

                    const SizedBox(height: 26),

                    // KATALOG BUKU
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Koleksi Buku',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF303A35),
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: bukaKatalog,
                          child: const Text('Lihat Semua'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: daftarBuku.length,
                      gridDelegate:
                          SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: jumlahKolom,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        mainAxisExtent: 225,
                      ),
                      itemBuilder: (context, index) {
                        return kartuBuku(daftarBuku[index]);
                      },
                    ),

                    const SizedBox(height: 28),

                    // DAFTAR PEMINJAMAN
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Data Peminjaman',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF303A35),
                            ),
                          ),
                        ),
                        TextButton.icon(
                          onPressed: tambahPeminjaman,
                          icon: const Icon(Icons.add, size: 18),
                          label: const Text('Tambah'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    daftarPeminjamanWidget(),
                    const SizedBox(height: 80),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: tambahPeminjaman,
        icon: const Icon(Icons.add),
        label: const Text('Tambah Peminjaman'),
      ),
    );
  }
}

// ======================================================
// HALAMAN KATALOG BUKU
// ======================================================



class KatalogScreen extends StatelessWidget {
  final List<Buku> daftarBuku;
  final PenyimpananFotoBuku penyimpananFoto;
  final Future<void> Function(Buku) onPilihFoto;
  final Function(Buku) onTambahBuku;
  final Future<void> Function(Buku) onHapusBuku;

  const KatalogScreen({
    super.key,
    required this.daftarBuku,
    required this.penyimpananFoto,
    required this.onPilihFoto,
    required this.onTambahBuku,
    required this.onHapusBuku,
  });


  @override
  Widget build(BuildContext context) {
    const hijau = Color(0xFF315C50);
    const krem = Color(0xFFF7F5EF);
    const sage = Color(0xFFDCE8DF);
    const abu = Color(0xFF68736D);

    return Scaffold(
      backgroundColor: krem,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: hijau,
        elevation: 0,
        title: const Text(
          'Katalog Buku',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // HEADER KATALOG
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Koleksi Buku',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: hijau,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Temukan buku yang ingin dibaca',
                    style: TextStyle(
                      fontSize: 13,
                      color: abu,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: sage,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      '${daftarBuku.length}',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: hijau,
                      ),
                    ),
                    const Text(
                      'Buku',
                      style: TextStyle(
                        fontSize: 11,
                        color: hijau,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 22),
          Align(
          alignment: Alignment.centerRight,
          child: ElevatedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => FormTambahBuku(
                    onSimpan: onTambahBuku,
                  ),
                ),
              );
            },
            icon: const Icon(Icons.add),
            label: const Text('Tambah Buku'),
            style: ElevatedButton.styleFrom(
              backgroundColor: hijau,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 12,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
        const SizedBox(height: 18),

          // DAFTAR BUKU
          ...daftarBuku.map((buku) {
            return Container(
              margin: const EdgeInsets.only(bottom: 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailBukuScreen(
                        buku: buku,
                        penyimpananFoto: penyimpananFoto,
                        onPilihFoto: onPilihFoto,
                      ),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // FOTO SAMPUL
                      FutureBuilder<Uint8List?>(
                        future: penyimpananFoto.ambilFoto(buku.id),
                        builder: (context, snapshot) {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              width: 76,
                              height: 100,
                              color: sage,
                              child: snapshot.hasData &&
                                      snapshot.data != null
                                  ? Image.memory(
                                      snapshot.data!,
                                      fit: BoxFit.cover,
                                    )
                                  : const Icon(
                                      Icons.menu_book_rounded,
                                      size: 38,
                                      color: hijau,
                                    ),
                            ),
                          );
                        },
                      ),

                      const SizedBox(width: 15),

                      // INFORMASI BUKU
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              buku.judul,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: hijau,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Penulis: ${buku.penulis}',
                              style: const TextStyle(
                                fontSize: 12,
                                color: abu,
                              ),
                            ),
                            const SizedBox(height: 7),
                            Text(
                              buku.deskripsi,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 12,
                                color: abu,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: buku.tersedia
                                    ? sage
                                    : const Color(0xFFF3E4E1),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                buku.tersedia
                                    ? 'Stok: ${buku.stok}'
                                    : 'Stok habis',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: buku.tersedia
                                      ? hijau
                                      : Colors.red.shade700,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(width: 5),

                      // TOMBOL FOTO
                      IconButton(
                        tooltip: 'Tambah atau ubah foto',
                        onPressed: () => onPilihFoto(buku),
                        icon: const Icon(
                          Icons.add_a_photo_outlined,
                          color: hijau,
                          size: 21,
                        ),
                      ),
                      
                      IconButton(
                        tooltip: 'Hapus buku',
                        onPressed: () async {
                          final konfirmasi = await showDialog<bool>(
                            context: context,
                            builder: (dialogContext) => AlertDialog(
                              title: const Text('Hapus Buku?'),
                              content: Text(
                                'Buku "${buku.judul}" beserta foto dan dokumen pendukungnya akan dihapus. Lanjutkan?',
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(dialogContext, false);
                                  },
                                  child: const Text('Batal'),
                                ),
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(dialogContext, true);
                                  },
                                  style: TextButton.styleFrom(
                                    foregroundColor: Colors.red,
                                  ),
                                  child: const Text('Hapus'),
                                ),
                              ],
                            ),
                          );

                          if (konfirmasi == true) {
                            await onHapusBuku(buku);

                            if (context.mounted) {
                              Navigator.pop(context);
                            }
                          }
                        },
                        icon: const Icon(
                          Icons.delete_outline,
                          color: Colors.red,
                          size: 21,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class FormTambahBuku extends StatefulWidget {
  final Function(Buku) onSimpan;

  const FormTambahBuku({
    super.key,
    required this.onSimpan,
  });

  @override
  State<FormTambahBuku> createState() => _FormTambahBukuState();
}



class _FormTambahBukuState extends State<FormTambahBuku> {
  final _formKey = GlobalKey<FormState>();

  final _judulController = TextEditingController();
  final _penulisController = TextEditingController();
  final _deskripsiController = TextEditingController();
  final _stokController = TextEditingController();

  final DokumenService _dokumenService = DokumenService();
  final PenyimpananDokumenBuku _penyimpananDokumen =
      PenyimpananDokumenBuku();

  PlatformFile? _dokumenTerpilih;

  @override
  void dispose() {
    _judulController.dispose();
    _penulisController.dispose();
    _deskripsiController.dispose();
    _stokController.dispose();
    super.dispose();
  }

  Future<void> pilihDokumen() async {
    try {
      final dokumen =
          await _dokumenService.pilihDokumenPendukung();

      if (dokumen == null) return;

      setState(() {
        _dokumenTerpilih = dokumen;
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Gagal memilih dokumen. Silakan coba kembali.'),
        ),
      );
    }
  }

  Future<void> simpanBuku() async {
    if (!_formKey.currentState!.validate()) return;

    final bukuBaru = Buku(
      id: 'BUKU${DateTime.now().millisecondsSinceEpoch}',
      judul: _judulController.text.trim(),
      penulis: _penulisController.text.trim(),
      deskripsi: _deskripsiController.text.trim(),
      stok: int.parse(_stokController.text),
      dokumenNama: _dokumenTerpilih?.name,
    );

    try {
      if (_dokumenTerpilih != null) {
        final bytes = await _dokumenTerpilih!.readAsBytes();

        await _penyimpananDokumen.simpanDokumen(
          bukuBaru.id,
          bytes,
          _dokumenTerpilih!.name,
        );
      }

      widget.onSimpan(bukuBaru);

      if (!mounted) return;
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Buku atau dokumen gagal disimpan. Silakan coba kembali.',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F5EF),
      appBar: AppBar(
        title: const Text('Tambah Buku'),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF315C50),
        elevation: 0,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Informasi Buku',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF315C50),
              ),
            ),
            const SizedBox(height: 20),

            TextFormField(
              controller: _judulController,
              decoration: const InputDecoration(
                labelText: 'Judul Buku',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                final judul = value?.trim() ?? '';
                if (judul.isEmpty) {
                  return 'Judul buku harus diisi';
                }
                if (judul.length > 100) {
                  return 'Judul buku maksimal 100 karakter';
                }
                return null;
              },
            ),
            const SizedBox(height: 15),

            TextFormField(
              controller: _penulisController,
              decoration: const InputDecoration(
                labelText: 'Nama Penulis',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                final penulis = value?.trim() ?? '';
                if (penulis.isEmpty) {
                  return 'Nama penulis harus diisi';
                }
                if (penulis.length > 100) {
                  return 'Nama penulis maksimal 100 karakter';
                }
                return null;
              },
            ),
            const SizedBox(height: 15),

            TextFormField(
              controller: _deskripsiController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Deskripsi Buku',
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
              ),
              validator: (value) {
                final deskripsi = value?.trim() ?? '';
                if (deskripsi.isEmpty) {
                  return 'Deskripsi buku harus diisi';
                }
                if (deskripsi.length > 500) {
                  return 'Deskripsi maksimal 500 karakter';
                }
                return null;
              },
            ),
            const SizedBox(height: 15),

            TextFormField(
              controller: _stokController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Jumlah Stok',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                final input = value?.trim() ?? '';
                if (input.isEmpty) {
                  return 'Jumlah stok harus diisi';
                }

                final stok = int.tryParse(input);
                if (stok == null) {
                  return 'Stok harus berupa bilangan bulat';
                }
                if (stok < 0) {
                  return 'Stok tidak boleh negatif';
                }
                if (stok > 10000) {
                  return 'Stok maksimal 10.000';
                }
                return null;
              },
            ),

            const SizedBox(height: 25),

            const Text(
              'Dokumen Pendukung',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF315C50),
              ),
            ),
            const SizedBox(height: 10),

            OutlinedButton.icon(
              onPressed: pilihDokumen,
              icon: const Icon(Icons.attach_file),
              label: const Text('Pilih Dokumen (PDF, DOC, DOCX)'),
            ),

            if (_dokumenTerpilih != null) ...[
              const SizedBox(height: 10),
              Row(
                children: [
                  const Icon(
                    Icons.description_outlined,
                    color: Color(0xFF315C50),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _dokumenTerpilih!.name,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        _dokumenTerpilih = null;
                      });
                    },
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
            ],

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: simpanBuku,
                icon: const Icon(Icons.save_outlined),
                label: const Text('Simpan Buku'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF315C50),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DetailBukuScreen extends StatefulWidget {
  final Buku buku;
  final PenyimpananFotoBuku penyimpananFoto;
  final Future<void> Function(Buku) onPilihFoto;

  const DetailBukuScreen({
    super.key,
    required this.buku,
    required this.penyimpananFoto,
    required this.onPilihFoto,
  });

  @override
  State<DetailBukuScreen> createState() => _DetailBukuScreenState();
}

class _DetailBukuScreenState extends State<DetailBukuScreen> {
  final PenyimpananDokumenBuku _penyimpananDokumen =
    PenyimpananDokumenBuku();

Future<void> unduhDokumen() async {
  try {
    final bytes = await _penyimpananDokumen.ambilDokumen(
      widget.buku.id,
    );

    final namaFile = await _penyimpananDokumen.ambilNamaDokumen(
      widget.buku.id,
    );

    if (bytes == null || namaFile == null) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Dokumen tidak ditemukan.'),
        ),
      );
      return;
    }

    final blob = web.Blob(
      [bytes.toJS].toJS,
    );

    final url = web.URL.createObjectURL(blob);
    final link = web.HTMLAnchorElement()
      ..href = url
      ..download = namaFile;

    link.click();
    web.URL.revokeObjectURL(url);
  } catch (e) {
    debugPrint('Gagal mengunduh dokumen: $e');

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Dokumen gagal diunduh. Silakan coba kembali.'),
      ),
    );
  }
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Buku'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: FutureBuilder<Uint8List?>(
                future: widget.penyimpananFoto.ambilFoto(widget.buku.id),
                builder: (context, snapshot) {
                  if (snapshot.hasData && snapshot.data != null) {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.memory(
                        snapshot.data!,
                        height: 260,
                        width: 190,
                        fit: BoxFit.cover,
                      ),
                    );
                  }

                  return Container(
                    height: 260,
                    width: 190,
                    decoration: BoxDecoration(
                      color: const Color(0xFFDCE8DF),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.menu_book_rounded,
                      size: 80,
                      color: Color(0xFF315C50),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton.icon(
                onPressed: () async {
                  await widget.onPilihFoto(widget.buku);
                  if (mounted) setState(() {});
                },
                icon: const Icon(Icons.add_a_photo),
                label: const Text('Tambah / Ubah Foto'),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              widget.buku.judul,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text('Penulis: ${widget.buku.penulis}'),
            const SizedBox(height: 12),
            Text(widget.buku.deskripsi),
            const SizedBox(height: 12),
            Text('Stok: ${widget.buku.stok}'),
            const SizedBox(height: 24),

            const Divider(),

            const SizedBox(height: 12),

            const Text(
              'Dokumen Pendukung',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            if (widget.buku.dokumenNama != null) ...[
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFDCE8DF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.description_outlined,
                      color: Color(0xFF315C50),
                      size: 32,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        widget.buku.dokumenNama!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    IconButton(
                      onPressed: unduhDokumen,
                      icon: const Icon(
                        Icons.download_rounded,
                        color: Color(0xFF315C50),
                      ),
                      tooltip: 'Unduh dokumen',
                    ),
                  ],
                ),
              ),
            ] else ...[
              const Text(
                'Belum ada dokumen pendukung.',
                style: TextStyle(color: Colors.grey),
              ),
            ],
                      ],
                    ),
                  ),
                );
              }
            }

// ======================================================
// FORM TAMBAH PEMINJAMAN
// ======================================================

class FormPeminjamanDialog extends StatefulWidget {
  final List<Buku> daftarBuku;

  const FormPeminjamanDialog({
    super.key,
    required this.daftarBuku,
  });

  @override
  State<FormPeminjamanDialog> createState() =>
      _FormPeminjamanDialogState();
}

class _FormPeminjamanDialogState
    extends State<FormPeminjamanDialog> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController namaController = TextEditingController();
  final TextEditingController nimController = TextEditingController();

  String? bukuTerpilih;

  @override
  void dispose() {
    namaController.dispose();
    nimController.dispose();
    super.dispose();
  }

  void simpanPeminjaman() {
    if (!_formKey.currentState!.validate()) return;

    final dataBaru = Peminjaman(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      nama: namaController.text.trim(),
      nim: nimController.text.trim(),
      judulBuku: bukuTerpilih!,
      tanggal: DateTime.now(),
      status: 'Diproses',
    );

    Navigator.pop(context, dataBaru);
  }

  @override
  Widget build(BuildContext context) {
    final bukuTersedia =
        widget.daftarBuku.where((buku) => buku.tersedia).toList();

    return AlertDialog(
      title: const Text('Tambah Peminjaman'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: namaController,
                decoration: const InputDecoration(
                  labelText: 'Nama Peminjam',
                  prefixIcon: Icon(Icons.person_outline),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Nama peminjam wajib diisi';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: nimController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'NIM',
                  prefixIcon: Icon(Icons.badge_outlined),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'NIM wajib diisi';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<String>(
                value: bukuTerpilih,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Judul Buku',
                  prefixIcon: Icon(Icons.menu_book_outlined),
                ),
                items: bukuTersedia.map((buku) {
                  return DropdownMenuItem<String>(
                    value: buku.judul,
                    child: Text(
                      buku.judul,
                      overflow: TextOverflow.ellipsis,
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    bukuTerpilih = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Silakan pilih buku';
                  }
                  return null;
                },
              ),
              if (bukuTersedia.isEmpty)
                const Padding(
                  padding: EdgeInsets.only(top: 8),
                  child: Text(
                    'Belum ada buku yang tersedia.',
                    style: TextStyle(color: Colors.red),
                  ),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        ElevatedButton(
          onPressed: bukuTersedia.isEmpty ? null : simpanPeminjaman,
          child: const Text('Simpan'),
        ),
      ],
    );
  }
}
