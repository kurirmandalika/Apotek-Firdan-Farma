import '../database/database_helper.dart';
import '../models/obat.dart';

class ObatService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<List<Obat>> getAll({String? keyword, int? kategoriId}) async {
    final db = await _dbHelper.database;
    final rows = await db.rawQuery(
      '''
      SELECT o.*, k.nama as kategori_nama
      FROM obat o
      LEFT JOIN kategori_obat k ON o.kategori_id = k.id
      WHERE (? IS NULL OR o.nama LIKE ?)
        AND (? IS NULL OR o.kategori_id = ?)
      ORDER BY o.nama ASC
    ''',
      [keyword, keyword != null ? '%$keyword%' : null, kategoriId, kategoriId],
    );

    return rows.map((row) => Obat.fromMap(row)).toList();
  }

  Future<Obat?> getById(int id) async {
    final db = await _dbHelper.database;
    final rows = await db.rawQuery(
      '''
      SELECT o.*, k.nama as kategori_nama
      FROM obat o
      LEFT JOIN kategori_obat k ON o.kategori_id = k.id
      WHERE o.id = ?
    ''',
      [id],
    );

    if (rows.isEmpty) return null;
    return Obat.fromMap(rows.first);
  }

  Future<int> getTotalCount() async {
    final db = await _dbHelper.database;
    final result = await db.rawQuery('SELECT COUNT(*) as c FROM obat');
    return (result.first['c'] as num).toInt();
  }

  Future<List<Obat>> getLowStock() async {
    final db = await _dbHelper.database;
    final rows = await db.rawQuery('''
      SELECT o.*, k.nama as kategori_nama
      FROM obat o
      LEFT JOIN kategori_obat k ON o.kategori_id = k.id
      WHERE o.stok_tersedia <= o.stok_minimal
      ORDER BY o.stok_tersedia ASC
    ''');
    return rows.map((row) => Obat.fromMap(row)).toList();
  }

  Future<int> insert(Obat obat) async {
    final db = await _dbHelper.database;
    return await db.insert('obat', obat.toMap()..remove('id'));
  }

  Future<int> update(Obat obat) async {
    final db = await _dbHelper.database;
    return await db.update(
      'obat',
      obat.toMap(),
      where: 'id = ?',
      whereArgs: [obat.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await _dbHelper.database;
    return await db.delete('obat', where: 'id = ?', whereArgs: [id]);
  }
}