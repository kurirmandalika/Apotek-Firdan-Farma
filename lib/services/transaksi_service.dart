import 'package:flutter/foundation.dart';
import '../database/database_helper.dart';
import '../models/detail_transaksi.dart';
import '../models/transaksi.dart';
import '../services/spreadsheet_service.dart';

class TransaksiService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;
  final SpreadsheetService _spreadsheetService = SpreadsheetService();

  Future<List<Transaksi>> getAll() async {
    final db = await _dbHelper.database;
    final rows = await db.query('transaksi', orderBy: 'tanggal DESC');
    return rows.map((row) => Transaksi.fromMap(row)).toList();
  }

  Future<int> getTodayCount() async {
    final db = await _dbHelper.database;
    final today = DateTime.now().toIso8601String().substring(0, 10);
    final result = await db.rawQuery(
      "SELECT COUNT(*) as c FROM transaksi WHERE date(tanggal) = date(?)",
      [today],
    );
    return (result.first['c'] as num).toInt();
  }

  Future<List<Map<String, Object?>>> getDetail(int transaksiId) async {
    final db = await _dbHelper.database;
    return db.rawQuery('''
      SELECT dt.*, o.nama as nama_obat
      FROM detail_transaksi dt
      JOIN obat o ON dt.obat_id = o.id
      WHERE dt.transaksi_id = ?
    ''', [transaksiId]);
  }

  Future<int> createTransaksi({
    required String nomorTransaksi,
    required double total,
    required double bayar,
    required List<DetailTransaksi> items,
  }) async {
    final db = await _dbHelper.database;

    final transaksiId = await db.transaction<int>((txn) async {
      final id = await txn.insert('transaksi', {
        'nomor_transaksi': nomorTransaksi,
        'total': total,
        'bayar': bayar,
        'kembali': bayar - total,
        'tanggal': DateTime.now().toIso8601String(),
        'jumlah_item': items.length,
      });

      for (final item in items) {
        final obatRows = await txn.query('obat', where: 'id = ?', whereArgs: [item.obatId], limit: 1);
        if (obatRows.isEmpty) {
          throw Exception('Obat dengan id ${item.obatId} tidak ditemukan');
        }
        final currentStock = (obatRows.first['stok_tersedia'] as int?) ?? 0;
        if (currentStock < item.jumlah) {
          final namaObat = obatRows.first['nama'] as String? ?? 'obat';
          throw Exception('Stok $namaObat tidak mencukupi (tersisa $currentStock)');
        }

        await txn.insert(
          'detail_transaksi',
          item.toMap()
            ..remove('id')
            ..['transaksi_id'] = id,
        );
        await txn.update(
          'obat',
          {'stok_tersedia': currentStock - item.jumlah},
          where: 'id = ?',
          whereArgs: [item.obatId],
        );
      }

      return id;
    });

    try {
      await _spreadsheetService.syncDatabaseToSpreadsheet();
    } catch (e) {
      debugPrint('Realtime XLSX sync error on sale transaction: $e');
    }

    return transaksiId;
  }
}