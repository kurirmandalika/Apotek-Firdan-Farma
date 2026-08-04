import '../database/database_helper.dart';

class LaporanHarian {
  final String tanggal;
  final double totalPenjualan;
  final int jumlahTransaksi;

  LaporanHarian({
    required this.tanggal,
    required this.totalPenjualan,
    required this.jumlahTransaksi,
  });
}

class ObatTerlaris {
  final String namaObat;
  final int totalTerjual;

  ObatTerlaris({required this.namaObat, required this.totalTerjual});
}

class LaporanService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<List<LaporanHarian>> getLaporanHarian({
    required DateTime dari,
    required DateTime sampai,
  }) async {
    final db = await _dbHelper.database;
    final rows = await db.rawQuery('''
      SELECT date(tanggal) as hari, SUM(total) as total, COUNT(*) as jumlah
      FROM transaksi
      WHERE date(tanggal) BETWEEN date(?) AND date(?)
      GROUP BY date(tanggal)
      ORDER BY hari DESC
    ''', [dari.toIso8601String(), sampai.toIso8601String()]);

    return rows
        .map((r) => LaporanHarian(
              tanggal: r['hari'] as String,
              totalPenjualan: (r['total'] as num?)?.toDouble() ?? 0,
              jumlahTransaksi: (r['jumlah'] as num?)?.toInt() ?? 0,
            ))
        .toList();
  }

  Future<List<ObatTerlaris>> getObatTerlaris({
    required DateTime dari,
    required DateTime sampai,
    int limit = 5,
  }) async {
    final db = await _dbHelper.database;
    final rows = await db.rawQuery('''
      SELECT o.nama as nama, SUM(dt.jumlah) as total
      FROM detail_transaksi dt
      JOIN transaksi t ON dt.transaksi_id = t.id
      JOIN obat o ON dt.obat_id = o.id
      WHERE date(t.tanggal) BETWEEN date(?) AND date(?)
      GROUP BY dt.obat_id
      ORDER BY total DESC
      LIMIT ?
    ''', [dari.toIso8601String(), sampai.toIso8601String(), limit]);

    return rows
        .map((r) => ObatTerlaris(
              namaObat: r['nama'] as String,
              totalTerjual: (r['total'] as num?)?.toInt() ?? 0,
            ))
        .toList();
  }
}