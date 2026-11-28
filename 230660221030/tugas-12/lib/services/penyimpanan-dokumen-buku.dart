
import 'dart:typed_data';
import 'package:sembast/blob.dart';
import 'package:sembast_web/sembast_web.dart';

class PenyimpananDokumenBuku {
  Database? _database;

  final _store = stringMapStoreFactory.store('dokumen_buku');

  Future<Database> get database async {
    _database ??= await databaseFactoryWeb.openDatabase(
      'pustakaku_dokumen.db',
    );

    return _database!;
  }

  Future<void> simpanDokumen(
    String idBuku,
    Uint8List bytes,
    String namaFile,
  ) async {
    final db = await database;

    await _store.record(idBuku).put(db, {
      'nama': namaFile,
      'file': Blob(bytes),
    });
  }

  Future<Uint8List?> ambilDokumen(String idBuku) async {
    final db = await database;
    final data = await _store.record(idBuku).get(db);

    if (data == null) return null;

    final file = data['file'] as Blob;
    return file.bytes;
  }

  Future<String?> ambilNamaDokumen(String idBuku) async {
    final db = await database;
    final data = await _store.record(idBuku).get(db);

    if (data == null) return null;

    return data['nama'] as String?;
  }

  Future<void> hapusDokumen(String idBuku) async {
    final db = await database;
    await _store.record(idBuku).delete(db);
  }
}
