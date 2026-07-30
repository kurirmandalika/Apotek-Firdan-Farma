import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class BackupService {
  Future<String> exportDatabase(String dbName) async {
    final dir = await getApplicationDocumentsDirectory();
    final source = File(p.join(dir.path, dbName));
    if (!await source.exists()) {
      throw Exception('Database tidak ditemukan');
    }

    final exportDir = await getTemporaryDirectory();
    final target = File(p.join(exportDir.path, '$dbName.backup'));
    await source.copy(target.path);
    return target.path;
  }

  Future<void> shareBackup(String path) async {
    await SharePlus.instance.share(
      ShareParams(files: [XFile(path)], text: 'Backup database apotek'),
    );
  }

  Future<bool> importDatabase(String sourcePath, String dbName) async {
    final dir = await getApplicationDocumentsDirectory();
    final target = File(p.join(dir.path, dbName));
    final source = File(sourcePath);
    if (!await source.exists()) return false;
    await target.writeAsBytes(await source.readAsBytes());
    return true;
  }
}
