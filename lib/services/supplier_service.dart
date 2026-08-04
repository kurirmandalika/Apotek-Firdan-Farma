import '../database/database_helper.dart';
import '../models/supplier.dart';

class SupplierService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<List<Supplier>> getAll() async {
    final db = await _dbHelper.database;
    final rows = await db.query('supplier', orderBy: 'nama ASC');
    return rows.map((r) => Supplier.fromMap(r)).toList();
  }

  Future<int> insert(Supplier supplier) async {
    final db = await _dbHelper.database;
    return db.insert('supplier', supplier.toMap()..remove('id'));
  }

  Future<int> update(Supplier supplier) async {
    final db = await _dbHelper.database;
    return db.update(
      'supplier',
      supplier.toMap(),
      where: 'id = ?',
      whereArgs: [supplier.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await _dbHelper.database;
    final used = await db.query('obat', where: 'supplier_id = ?', whereArgs: [id], limit: 1);
    if (used.isNotEmpty) {
      throw Exception('Supplier masih dipakai oleh obat, tidak bisa dihapus');
    }
    return db.delete('supplier', where: 'id = ?', whereArgs: [id]);
  }
}