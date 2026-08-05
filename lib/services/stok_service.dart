import 'package:flutter/foundation.dart';
import '../database/database_helper.dart';
import '../models/stok.dart';
import '../services/spreadsheet_service.dart';

class StokService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;
  final SpreadsheetService _spreadsheetService = SpreadsheetService();

  Future<List<Stok>> getHistory(int obatId) async {
    final db = await _dbHelper.database;
    final rows = await db.query('stok', where: 'obat_id = ?', whereArgs: [obatId], orderBy: 'tanggal DESC');
    return rows.map((row) => Stok.fromMap(row)).toList();
  }

  Future<int> updateStok({required int obatId, required String jenis, required int jumlah, String? catatan}) async {
    final db = await _dbHelper.database;
    final obatRow = await db.query('obat', where: 'id = ?', whereArgs: [obatId], limit: 1);
    if (obatRow.isEmpty) throw Exception('Obat tidak ditemukan');

    final currentStock = (obatRow.first['stok_tersedia'] as int?) ?? 0;
    if (jenis == 'keluar' && currentStock < jumlah) {
      throw Exception('Stok tidak mencukupi');
    }

    final newStock = jenis == 'masuk' ? currentStock + jumlah : currentStock - jumlah;

    await db.update('obat', {'stok_tersedia': newStock}, where: 'id = ?', whereArgs: [obatId]);
    final result = await db.insert('stok', {
      'obat_id': obatId,
      'jenis': jenis,
      'jumlah': jumlah,
      'catatan': catatan,
      'tanggal': DateTime.now().toIso8601String(),
    });

    try {
      await _spreadsheetService.syncDatabaseToSpreadsheet();
    } catch (e) {
      debugPrint('Realtime XLSX sync error on stock update: $e');
    }

    return result;
  }
}

