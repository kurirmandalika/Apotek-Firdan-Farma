import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../database/database_helper.dart';
import '../utils/app_constants.dart';

class BackupService {
  Future<String> exportDatabase() async {
    final dbHelper = DatabaseHelper.instance;
    final dbPath = await dbHelper.getDbPath();
    final source = File(dbPath);
    if (!await source.exists()) {
      throw Exception('Database tidak ditemukan');
    }

    final exportDir = await getTemporaryDirectory();
    final fileName =
        '${AppConstants.backupFilePrefix}_${DateTime.now().millisecondsSinceEpoch}.db';
    final target = File(p.join(exportDir.path, fileName));
    await source.copy(target.path);
    return target.path;
  }

  Future<void> shareBackup(String path) async {
    await SharePlus.instance.share(
      ShareParams(files: [XFile(path)], text: AppConstants.backupShareText),
    );
  }

  Future<bool> importDatabase(String sourcePath) async {
    final source = File(sourcePath);
    if (!await source.exists()) return false;

    final dbHelper = DatabaseHelper.instance;
    await dbHelper.closeAndReset();

    final dbPath = await dbHelper.getDbPath();
    final target = File(dbPath);
    await target.writeAsBytes(await source.readAsBytes());

    await dbHelper.database;
    return true;
  }
}
