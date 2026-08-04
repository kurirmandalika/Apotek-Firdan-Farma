import '../database/database_helper.dart';
import '../models/kategori_obat.dart';

class KategoriService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<List<KategoriObat>> getAll() async {
    final db = await _dbHelper.database;
    final rows = await db.query('kategori_obat', orderBy: 'nama ASC');
    return rows.map((r) => KategoriObat.fromMap(r)).toList();
  }

  Future<int> insert(KategoriObat kategori) async {
    final db = await _dbHelper.database;
    return db.insert('kategori_obat', kategori.toMap()..remove('id'));
  }

  Future<int> update(KategoriObat kategori) async {
    final db = await _dbHelper.database;
    return db.update(
      'kategori_obat',
      kategori.toMap(),
      where: 'id = ?',
      whereArgs: [kategori.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await _dbHelper.database;
    final used = await db.query('obat', where: 'kategori_id = ?', whereArgs: [id], limit: 1);
    if (used.isNotEmpty) {
      throw Exception('Kategori masih dipakai oleh obat, tidak bisa dihapus');
    }
    return db.delete('kategori_obat', where: 'id = ?', whereArgs: [id]);
  }
}