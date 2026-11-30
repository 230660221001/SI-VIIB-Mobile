
import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

// MODEL DATA BUKU
class DataBuku {
  final String id;
  final String judul;
  final String penulis;
  final String kategori;
  final String status;

  const DataBuku({
    required this.id,
    required this.judul,
    required this.penulis,
    required this.kategori,
    required this.status,
  });

  // Mengubah JSON API menjadi objek DataBuku
  factory DataBuku.fromJson(Map<String, dynamic> json) {
    return DataBuku(
      id: json['id'].toString(),
      judul: json['title'] ?? '',
      penulis: 'Pengguna ${json['userId'] ?? '-'}',
      kategori: 'Data Simulasi',
      status: 'Tersedia',
    );
  }

  // Mengubah objek menjadi JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'judul': judul,
      'penulis': penulis,
      'kategori': kategori,
      'status': status,
    };
  }
}

// SERVICE REST API
class ApiService {
  static const String baseUrl =
      'https://jsonplaceholder.typicode.com';

  // GET: Mengambil daftar data
  Future<List<DataBuku>> getDaftarBuku() async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl/posts'))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);

        return data
            .map((item) => DataBuku.fromJson(item))
            .toList();
      } else {
        throw Exception(
          'Gagal mengambil data. Status: ${response.statusCode}',
        );
      }
    } on TimeoutException {
      throw Exception('Permintaan terlalu lama. Silakan coba lagi.');
    } on FormatException {
      throw Exception('Format data dari server tidak valid.');
    } on http.ClientException {
      throw Exception('Tidak dapat terhubung ke server API.');
    }
  }

  // POST: Mengirim data baru
  Future<DataBuku> tambahBuku(DataBuku buku) async {
    try {
      final response = await http
          .post(
            Uri.parse('$baseUrl/posts'),
            headers: {
              'Content-Type': 'application/json; charset=UTF-8',
            },
            body: jsonEncode({
              'title': buku.judul,
              'body': buku.penulis,
              'userId': 1,
            }),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 201) {
        final Map<String, dynamic> data = jsonDecode(response.body);

        return DataBuku.fromJson(data);
      } else {
        throw Exception(
          'Gagal menambahkan data. Status: ${response.statusCode}',
        );
      }
    } on TimeoutException {
      throw Exception('Pengiriman terlalu lama. Silakan coba lagi.');
    } on FormatException {
      throw Exception('Format respons dari server tidak valid.');
    } on http.ClientException {
      throw Exception('Tidak dapat mengirim data ke server API.');
    }
  }
}
