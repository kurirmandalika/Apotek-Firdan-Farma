import '../database/database_helper.dart';
import '../models/detail_transaksi.dart';
import '../models/transaksi.dart';

class TransaksiService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<List<Transaksi>> getAll() async {
    final db = await _dbHelper.database;
    final rows = await db.query('transaksi', orderBy: 'tanggal DESC');
    return rows.map((row) => Transaksi.fromMap(row)).toList();
  }

  Future<int> createTransaksi({
    required String nomorTransaksi,
    required double total,
    required double bayar,
    required List<DetailTransaksi> items,
  }) async {
    final db = await _dbHelper.database;
    await db.transaction((txn) async {
      final transaksiId = await txn.insert('transaksi', {
        'nomor_transaksi': nomorTransaksi,
        'total': total,
        'bayar': bayar,
        'kembali': bayar - total,
        'tanggal': DateTime.now().toIso8601String(),
        'jumlah_item': items.length,
      });

      for (final item in items) {
        await txn.insert('detail_transaksi', item.toMap()..remove('id')..['transaksi_id'] = transaksiId);
        final obatRows = await txn.query('obat', where: 'id = ?', whereArgs: [item.obatId], limit: 1);
        if (obatRows.isEmpty) throw Exception('Obat tidak ditemukan');
        final currentStock = (obatRows.first['stok_tersedia'] as int?) ?? 0;
        if (currentStock < item.jumlah) {
          throw Exception('Stok tidak mencukupi untuk ${item.obatId}');
        }
        await txn.update('obat', {'stok_tersedia': currentStock - item.jumlah}, where: 'id = ?', whereArgs: [item.obatId]);
      }
      return transaksiId;
    });
    return 1;
  }
}
