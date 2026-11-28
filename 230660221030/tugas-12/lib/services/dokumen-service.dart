import 'package:file_picker/file_picker.dart';

class DokumenService {
  Future<PlatformFile?> pilihDokumenPendukung() async {
    final hasil = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx'],
    );

    if (hasil.isEmpty) {
      return null;
    }

    return hasil.first;
  }
}
