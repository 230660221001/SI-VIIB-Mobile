
import 'package:flutter/material.dart';
import 'service-api.dart';

class HalamanApi extends StatefulWidget {
  const HalamanApi({super.key});

  @override
  State<HalamanApi> createState() => _HalamanApiState();
}

class _HalamanApiState extends State<HalamanApi> {
  final ApiService apiService = ApiService();

  final TextEditingController judulController = TextEditingController();
  final TextEditingController penulisController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  List<DataBuku> daftarBuku = [];

  bool isLoading = true;
  bool isSending = false;

  String? errorMessage;

  static const Color navy = Color(0xFF173B67);
  static const Color blue = Color(0xFF2563EB);
  static const Color background = Color(0xFFF4F7FC);

  @override
  void initState() {
    super.initState();
    muatDataBuku();
  }

  @override
  void dispose() {
    judulController.dispose();
    penulisController.dispose();
    super.dispose();
  }

  // ==========================================
  // MENGAMBIL DATA DARI API (GET)
  // ==========================================

  Future<void> muatDataBuku() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      // Jeda sementara 3 detik untuk screenshot loading.
      await Future.delayed(const Duration(seconds: 3));

      final data = await apiService.getDaftarBuku();

      if (!mounted) return;

      setState(() {
        daftarBuku = data;
        isLoading = false;
        errorMessage = null;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
        errorMessage = e.toString();
      });
    }
  }

  // ==========================================
  // MENAMBAHKAN DATA KE API (POST)
  // ==========================================

  Future<void> tambahBuku() async {
    if (isSending) return;

    if (!formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      isSending = true;
    });

    final bukuBaru = DataBuku(
      id: '',
      judul: judulController.text.trim(),
      penulis: penulisController.text.trim(),
      kategori: 'Data Simulasi',
      status: 'Tersedia',
    );

    try {
      final hasil = await apiService.tambahBuku(bukuBaru);

      if (!mounted) return;

      setState(() {
        daftarBuku.insert(0, hasil);
      });

      judulController.clear();
      penulisController.clear();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Data berhasil dikirim ke API!'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal menambahkan data: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isSending = false;
        });
      }
    }
  }

  // ==========================================
  // VALIDASI INPUT
  // ==========================================

  String? validasiInput(String? value, String namaField) {
    if (value == null || value.trim().isEmpty) {
      return '$namaField tidak boleh kosong';
    }

    if (value.trim().length < 2) {
      return '$namaField minimal 2 karakter';
    }

    return null;
  }

  // ==========================================
  // TAMPILAN UTAMA
  // ==========================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'SIPUSKAM',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            Text(
              'Integrasi REST API',
              style: TextStyle(fontSize: 12),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Muat ulang data',
            onPressed: isLoading ? null : muatDataBuku,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            _buildHeader(),
            const SizedBox(height: 18),

            _buildStatistik(),
            const SizedBox(height: 20),

            _buildForm(),
            const SizedBox(height: 25),

            _buildJudulDaftar(),
            const SizedBox(height: 12),

            if (isLoading)
              _buildLoading()
            else if (errorMessage != null)
              _buildError()
            else if (daftarBuku.isEmpty)
              _buildEmpty()
            else
              ...daftarBuku.map(
                (buku) => _buildKartuBuku(buku),
              ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // HEADER
  // ==========================================

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [navy, blue],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.cloud_sync_rounded,
            color: Colors.white,
            size: 38,
          ),
          SizedBox(height: 14),
          Text(
            'Integrasi REST API',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 7),
          Text(
            'Menghubungkan aplikasi SIPUSKAM dengan layanan server melalui HTTP GET dan POST.',
            style: TextStyle(
              color: Colors.white,
              fontSize: 13,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // STATISTIK
  // ==========================================

  Widget _buildStatistik() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.library_books_rounded,
            color: blue,
            size: 32,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Data dari API',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
                Text(
                  '${
                    isLoading ? 'Memuat...' : daftarBuku.length
                  }',
                  style: const TextStyle(
                    color: navy,
                    fontWeight: FontWeight.bold,
                    fontSize: 21,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: isLoading
                  ? Colors.orange.withOpacity(0.12)
                  : errorMessage != null
                      ? Colors.red.withOpacity(0.12)
                      : Colors.green.withOpacity(0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              isLoading
                  ? 'Memuat'
                  : errorMessage != null
                      ? 'Error'
                      : 'Terhubung',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 11,
                color: isLoading
                    ? Colors.orange
                    : errorMessage != null
                        ? Colors.red
                        : Colors.green,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // FORM TAMBAH DATA
  // ==========================================

  Widget _buildForm() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Tambah Data Buku',
              style: TextStyle(
                color: navy,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'Masukkan data untuk dikirim ke server API.',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 20),

            TextFormField(
              controller: judulController,
              validator: (value) =>
                  validasiInput(value, 'Judul buku'),
              decoration: InputDecoration(
                labelText: 'Judul Buku',
                hintText: 'Masukkan judul buku',
                prefixIcon: const Icon(Icons.menu_book),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 15),

            TextFormField(
              controller: penulisController,
              validator: (value) =>
                  validasiInput(value, 'Penulis'),
              decoration: InputDecoration(
                labelText: 'Penulis',
                hintText: 'Masukkan nama penulis',
                prefixIcon: const Icon(Icons.person_outline),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: isSending ? null : tambahBuku,
                icon: isSending
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Icon(Icons.cloud_upload_outlined),
                label: Text(
                  isSending ? 'Mengirim...' : 'Tambah Buku',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: blue,
                  foregroundColor: Colors.white,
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

  // ==========================================
  // JUDUL DAFTAR
  // ==========================================

  Widget _buildJudulDaftar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'Daftar Data dari API',
          style: TextStyle(
            color: navy,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          '${daftarBuku.length} Data',
          style: const TextStyle(
            color: blue,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  // ==========================================
  // LOADING
  // ==========================================

  Widget _buildLoading() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 45),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Column(
        children: [
          SizedBox(
            height: 45,
            width: 45,
            child: CircularProgressIndicator(
              strokeWidth: 4,
              color: blue,
            ),
          ),
          SizedBox(height: 18),
          Text(
            'Sedang mengambil data...',
            style: TextStyle(
              color: navy,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Mohon tunggu sebentar.',
            style: TextStyle(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // ERROR
  // ==========================================

  Widget _buildError() {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.cloud_off_rounded,
            color: Colors.red,
            size: 48,
          ),
          const SizedBox(height: 12),
          const Text(
            'Gagal Mengambil Data',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: navy,
              fontSize: 17,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            errorMessage ?? 'Terjadi kesalahan.',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 18),
          ElevatedButton.icon(
            onPressed: isLoading ? null : muatDataBuku,
            icon: const Icon(Icons.refresh),
            label: const Text('Coba Lagi'),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // DATA KOSONG
  // ==========================================

  Widget _buildEmpty() {
    return Container(
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Column(
        children: [
          Icon(
            Icons.menu_book_outlined,
            size: 48,
            color: Colors.grey,
          ),
          SizedBox(height: 12),
          Text(
            'Belum Ada Data',
            style: TextStyle(
              color: navy,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // KARTU DATA BUKU
  // ==========================================

  Widget _buildKartuBuku(DataBuku buku) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              color: blue.withOpacity(0.10),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.menu_book_rounded,
              color: blue,
            ),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  buku.judul,
                  style: const TextStyle(
                    color: navy,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Penulis: ${buku.penulis}',
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  '${buku.kategori} • ${buku.status}',
                  style: const TextStyle(
                    color: blue,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.cloud_done_rounded,
            color: Colors.green,
            size: 22,
          ),
        ],
      ),
    );
  }
}
