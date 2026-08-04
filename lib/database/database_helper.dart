import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';
import 'package:path_provider/path_provider.dart';
import '../utils/app_constants.dart';

class DatabaseHelper {
  static const dbFileName = AppConstants.databaseFileName;

  static final DatabaseHelper instance = DatabaseHelper._internal();
  static Database? _database;

  DatabaseHelper._internal();

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<String> getDbPath() async {
    final documentsDirectory = await getApplicationDocumentsDirectory();
    return p.join(documentsDirectory.path, dbFileName);
  }

  Future<Database> _initDatabase() async {
    final path = await getDbPath();

    return await openDatabase(
      path,
      version: 1,
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: _onCreate,
    );
  }

  /// Menutup koneksi database aktif dan mereset cache.
  /// Wajib dipanggil sebelum menimpa file .db (misalnya saat restore backup).
  Future<void> closeAndReset() async {
    final db = _database;
    if (db != null) {
      await db.close();
    }
    _database = null;
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE kategori_obat (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        deskripsi TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE supplier (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        kontak TEXT,
        alamat TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE obat (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        kode_obat TEXT NOT NULL UNIQUE,
        kategori_id INTEGER NOT NULL,
        supplier_id INTEGER,
        harga_beli REAL NOT NULL,
        harga_jual REAL NOT NULL,
        stok_minimal INTEGER NOT NULL DEFAULT 5,
        stok_tersedia INTEGER NOT NULL DEFAULT 0,
        deskripsi TEXT,
        created_at TEXT NOT NULL,
        FOREIGN KEY (kategori_id) REFERENCES kategori_obat(id),
        FOREIGN KEY (supplier_id) REFERENCES supplier(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE stok (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        obat_id INTEGER NOT NULL,
        jenis TEXT NOT NULL,
        jumlah INTEGER NOT NULL,
        catatan TEXT,
        tanggal TEXT NOT NULL,
        FOREIGN KEY (obat_id) REFERENCES obat(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE transaksi (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nomor_transaksi TEXT NOT NULL UNIQUE,
        total REAL NOT NULL,
        bayar REAL NOT NULL,
        kembali REAL NOT NULL,
        tanggal TEXT NOT NULL,
        jumlah_item INTEGER NOT NULL DEFAULT 0
      )
    ''');

    await db.execute('''
      CREATE TABLE detail_transaksi (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        transaksi_id INTEGER NOT NULL,
        obat_id INTEGER NOT NULL,
        jumlah INTEGER NOT NULL,
        harga_satuan REAL NOT NULL,
        subtotal REAL NOT NULL,
        FOREIGN KEY (transaksi_id) REFERENCES transaksi(id),
        FOREIGN KEY (obat_id) REFERENCES obat(id)
      )
    ''');

    await db.execute('CREATE INDEX idx_obat_kategori ON obat(kategori_id)');
    await db.execute('CREATE INDEX idx_stok_obat ON stok(obat_id)');
    await db.execute('CREATE INDEX idx_detail_transaksi ON detail_transaksi(transaksi_id)');

    await seedInitialData(db);
  }

  Future<void> seedInitialData(Database db) async {
    await db.insert('kategori_obat', {
      'nama': 'Analgesik',
      'deskripsi': 'Obat pereda nyeri',
    });
    await db.insert('kategori_obat', {
      'nama': 'Antibiotik',
      'deskripsi': 'Obat untuk infeksi',
    });
    await db.insert('kategori_obat', {
      'nama': 'Vitamin',
      'deskripsi': 'Obat penunjang kesehatan',
    });

    await db.insert('supplier', {
      'nama': 'PT Sehat Jaya',
      'kontak': '08123456789',
      'alamat': 'Bandung',
    });
    await db.insert('supplier', {
      'nama': 'CV Farma Mandiri',
      'kontak': '08234567890',
      'alamat': 'Jakarta',
    });

    await db.insert('obat', {
      'nama': 'Paracetamol',
      'kode_obat': 'PAR001',
      'kategori_id': 1,
      'supplier_id': 1,
      'harga_beli': 2500,
      'harga_jual': 5000,
      'stok_minimal': 5,
      'stok_tersedia': 20,
      'deskripsi': 'Obat penurun demam',
      'created_at': DateTime.now().toIso8601String(),
    });

    await db.insert('obat', {
      'nama': 'Amoxicillin',
      'kode_obat': 'AMX002',
      'kategori_id': 2,
      'supplier_id': 2,
      'harga_beli': 8000,
      'harga_jual': 12000,
      'stok_minimal': 5,
      'stok_tersedia': 10,
      'deskripsi': 'Antibiotik kapsul',
      'created_at': DateTime.now().toIso8601String(),
    });

    await db.insert('obat', {
      'nama': 'Vitamin C',
      'kode_obat': 'VIT003',
      'kategori_id': 3,
      'supplier_id': 1,
      'harga_beli': 4000,
      'harga_jual': 7000,
      'stok_minimal': 5,
      'stok_tersedia': 15,
      'deskripsi': 'Vitamin untuk imun',
      'created_at': DateTime.now().toIso8601String(),
    });

    await db.insert('stok', {
      'obat_id': 1,
      'jenis': 'masuk',
      'jumlah': 20,
      'catatan': 'Stok awal',
      'tanggal': DateTime.now().toIso8601String(),
    });

    await db.insert('stok', {
      'obat_id': 2,
      'jenis': 'masuk',
      'jumlah': 10,
      'catatan': 'Stok awal',
      'tanggal': DateTime.now().toIso8601String(),
    });
  }
}