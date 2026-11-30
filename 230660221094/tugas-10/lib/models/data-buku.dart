
class DataBuku {
  final String id;
  final String judul;
  final String penulis;
  final String kategori;
  final String status;
  final int userId;

  const DataBuku({
    required this.id,
    required this.judul,
    required this.penulis,
    required this.kategori,
    required this.status,
    required this.userId,
  });

  factory DataBuku.fromJson(Map<String, dynamic> json) {
    return DataBuku(
      id: json['id']?.toString() ?? '',
      judul: json['title']?.toString() ?? '',
      penulis: json['body']?.toString() ?? '',
      kategori: 'Data Simulasi',
      status: 'Tersedia',
      userId: json['userId'] is int ? json['userId'] : 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'judul': judul,
      'penulis': penulis,
      'kategori': kategori,
      'status': status,
      'userId': userId,
    };
  }
}
