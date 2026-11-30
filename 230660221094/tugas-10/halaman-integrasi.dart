
import 'package:flutter/material.dart';
import 'services/service-integrasi.dart';

class HalamanIntegrasi extends StatefulWidget {
  const HalamanIntegrasi({super.key});

  @override
  State<HalamanIntegrasi> createState() => _HalamanIntegrasiState();
}

class _HalamanIntegrasiState extends State<HalamanIntegrasi> {
  final ServiceIntegrasi service = ServiceIntegrasi();

  late Future<List<DataBukuDenganPengguna>> futureData;

  @override
  void initState() {
    super.initState();
    futureData = service.getDataTerintegrasi();
  }

  void muatUlang() {
    setState(() {
      futureData = service.getDataTerintegrasi();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Integrasi Data SIPUSKAM'),
        backgroundColor: Colors.blue.shade800,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<List<DataBukuDenganPengguna>>(
        future: futureData,
        builder: (context, snapshot) {
          // Kondisi loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // Kondisi error
          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 60,
                    color: Colors.red,
                  ),
                  const SizedBox(height: 12),
                  const Text('Gagal mengambil data'),
                  const SizedBox(height: 8),
                  Text(
                    snapshot.error.toString(),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: muatUlang,
                    child: const Text('Coba Lagi'),
                  ),
                ],
              ),
            );
          }

          final daftarData = snapshot.data ?? [];

          // Kondisi data kosong
          if (daftarData.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.inbox_outlined, size: 60),
                  const SizedBox(height: 12),
                  const Text('Belum ada data tersedia'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: muatUlang,
                    child: const Text('Muat Ulang'),
                  ),
                ],
              ),
            );
          }

          // Kondisi data berhasil
          return RefreshIndicator(
            onRefresh: () async {
              muatUlang();
              await futureData;
            },
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: daftarData.length,
              itemBuilder: (context, index) {
                final item = daftarData[index];
                final buku = item.buku;
                final pengguna = item.pengguna;

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          buku.judul,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text('ID Buku: ${buku.id}'),
                        Text('Isi: ${buku.penulis}'),
                        Text('Kategori: ${buku.kategori}'),
                        Text('Status: ${buku.status}'),
                        const Divider(height: 24),
                        const Text(
                          'Informasi Pengguna',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Nama: ${pengguna?.nama ?? 'Tidak ditemukan'}',
                        ),
                        Text(
                          'Email: ${pengguna?.email ?? 'Tidak ditemukan'}',
                        ),
                        Text('User ID: ${buku.userId}'),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
