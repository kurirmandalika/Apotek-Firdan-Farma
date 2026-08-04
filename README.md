# Project Overview & Context

Proyek ini adalah aplikasi Flutter berbasis mobile untuk manajemen apotek sederhana dengan fitur utama:

- dashboard ringkasan data obat dan transaksi,
- manajemen data obat,
- pencatatan stok masuk/keluar,
- pencatatan transaksi penjualan,
- pengaturan PIN untuk akses aplikasi,
- backup database.

Tujuan perubahan yang dilakukan adalah memperbaiki struktur kode, mengurangi hardcode, menstandardisasi konstanta aplikasi, memperbaiki dependency yang memblokir build, serta memastikan aplikasi dapat berjalan dan diuji dengan baik.

---

# Modified Files & Full Source Code

## 1. lib/main.dart

```dart
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:provider/provider.dart';
import 'providers/obat_provider.dart';
import 'screens/dashboard/dashboard_screen.dart';
import 'screens/obat/obat_list_screen.dart';
import 'screens/pin/pin_screen.dart';
import 'screens/stok/stok_screen.dart';
import 'screens/transaksi/transaksi_screen.dart';
import 'utils/app_constants.dart';
import 'utils/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const FirdanFarmaApp());
}

class FirdanFarmaApp extends StatelessWidget {
  const FirdanFarmaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => ObatProvider())],
      child: MaterialApp(
        title: AppConstants.appName,
        theme: AppTheme.lightTheme(),
        home: const AppShell(),
      ),
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _currentIndex = 0;
  final _storage = const FlutterSecureStorage();

  final List<Widget> _pages = const [
    DashboardScreen(),
    ObatListScreen(),
    StokScreen(),
    TransaksiScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _checkPin();
  }

  Future<void> _checkPin() async {
    final pin = await _storage.read(key: AppConstants.appPinStorageKey);
    if (!mounted) return;
    if (pin == null || pin.isEmpty) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const PinScreen(requireSetup: true)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) => setState(() => _currentIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          NavigationDestination(icon: Icon(Icons.medication), label: 'Obat'),
          NavigationDestination(icon: Icon(Icons.inventory), label: 'Stok'),
          NavigationDestination(
            icon: Icon(Icons.point_of_sale),
            label: 'Transaksi',
          ),
        ],
      ),
    );
  }
}
```

## 2. lib/database/database_helper.dart

```dart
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
```

## 3. lib/utils/app_constants.dart

```dart
class AppConstants {
  static const String appName = 'Firdan Farma';
  static const String appPinStorageKey = 'app_pin';
  static const String databaseFileName = 'apotek.db';
  static const String backupFilePrefix = 'backup_apotek';
  static const String backupShareText = 'Backup database apotek';
  static const int pinLength = 6;
  static const int defaultStokMinimal = 5;
  static const String currencySymbol = 'Rp';
  static const String transactionPrefix = 'TRX';

  static const String dashboardTitle = 'Dashboard';
  static const String obatTitle = 'Data Obat';
  static const String stokTitle = 'Stok';
  static const String transaksiTitle = 'Input Transaksi';
  static const String pinSetupTitle = 'Set PIN';
  static const String pinVerifyTitle = 'PIN';
  static const String riwayatTitle = 'Riwayat Transaksi';
  static const String searchObatHint = 'Cari obat';
  static const String noObatData = 'Belum ada data obat';
  static const String noTransactionData = 'Belum ada transaksi';
  static const String pinStatusPrompt = 'Masukkan PIN';
  static const String pinWrongMessage = 'PIN salah';
  static const String pinLabel = 'PIN';
  static const String savePinButton = 'Simpan PIN';
  static const String verifyPinButton = 'Verifikasi PIN';
  static const String submitTransactionButton = 'Simpan Transaksi';
  static const String addToCartButton = 'Tambah';
  static const String closeButton = 'Tutup';
  static const String editButton = 'Edit';
  static const String cancelButton = 'Batal';
  static const String saveButton = 'Simpan';
}
```

## 4. lib/models/obat.dart

```dart
import '../utils/app_constants.dart';

class Obat {
  final int? id;
  final String nama;
  final String kodeObat;
  final int kategoriId;
  final int? supplierId;
  final double hargaBeli;
  final double hargaJual;
  final int stokMinimal;
  final int stokTersedia;
  final String? deskripsi;
  final String? createdAt;
  final String? kategoriNama;

  Obat({
    this.id,
    required this.nama,
    required this.kodeObat,
    required this.kategoriId,
    this.supplierId,
    required this.hargaBeli,
    required this.hargaJual,
    this.stokMinimal = AppConstants.defaultStokMinimal,
    this.stokTersedia = 0,
    this.deskripsi,
    this.createdAt,
    this.kategoriNama,
  });

  factory Obat.fromMap(Map<String, dynamic> map) {
    return Obat(
      id: map['id'] as int?,
      nama: map['nama'] as String,
      kodeObat: map['kode_obat'] as String,
      kategoriId: map['kategori_id'] as int,
      supplierId: map['supplier_id'] as int?,
      hargaBeli: (map['harga_beli'] as num).toDouble(),
      hargaJual: (map['harga_jual'] as num).toDouble(),
      stokMinimal:
          map['stok_minimal'] as int? ?? AppConstants.defaultStokMinimal,
      stokTersedia: map['stok_tersedia'] as int? ?? 0,
      deskripsi: map['deskripsi'] as String?,
      createdAt: map['created_at'] as String?,
      kategoriNama: map['kategori_nama'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      'kode_obat': kodeObat,
      'kategori_id': kategoriId,
      'supplier_id': supplierId,
      'harga_beli': hargaBeli,
      'harga_jual': hargaJual,
      'stok_minimal': stokMinimal,
      'stok_tersedia': stokTersedia,
      'deskripsi': deskripsi,
      'created_at': createdAt,
    };
  }
}
```

## 5. lib/providers/obat_provider.dart

```dart
import 'package:flutter/foundation.dart';
import '../models/obat.dart';
import '../services/obat_service.dart';

class ObatProvider extends ChangeNotifier {
  final ObatService _service = ObatService();
  List<Obat> _items = [];
  bool _loading = false;
  String? _error;

  List<Obat> get items => _items;
  bool get loading => _loading;
  String? get error => _error;

  Future<void> load({String? keyword, int? kategoriId}) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _items = await _service.getAll(keyword: keyword, kategoriId: kategoriId);
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> create(Obat obat) async {
    await _service.insert(obat);
    await load();
  }

  Future<void> update(Obat obat) async {
    await _service.update(obat);
    await load();
  }

  Future<void> delete(int id) async {
    await _service.delete(id);
    await load();
  }
}
```

## 6. lib/services/obat_service.dart

```dart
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
```

## 7. lib/services/transaksi_service.dart

```dart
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

    return transaksiId;
  }
}
```

## 8. lib/services/backup_service.dart

```dart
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
```

## 9. lib/services/pin_service.dart

```dart
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../utils/app_constants.dart';

class PinService {
  static const _storageKey = AppConstants.appPinStorageKey;
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<bool> hasPin() async {
    final pin = await _storage.read(key: _storageKey);
    return pin != null && pin.isNotEmpty;
  }

  Future<void> setPin(String pin) async {
    await _storage.write(key: _storageKey, value: pin);
  }

  Future<void> updatePin(String pin) async {
    await _storage.write(key: _storageKey, value: pin);
  }

  Future<bool> verifyPin(String pin) async {
    final savedPin = await _storage.read(key: _storageKey);
    return savedPin == pin;
  }

  Future<void> clearPin() async {
    await _storage.delete(key: _storageKey);
  }
}
```

## 10. lib/screens/dashboard/dashboard_screen.dart

```dart
import 'package:flutter/material.dart';
import '../../services/obat_service.dart';
import '../../services/transaksi_service.dart';
import '../../utils/app_constants.dart';
import '../../utils/theme.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final _obatService = ObatService();
  final _transaksiService = TransaksiService();

  int _totalObat = 0;
  int _transaksiHariIni = 0;
  int _stokMenipis = 0;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final totalObat = await _obatService.getTotalCount();
    final transaksiHariIni = await _transaksiService.getTodayCount();
    final lowStock = await _obatService.getLowStock();
    if (!mounted) return;
    setState(() {
      _totalObat = totalObat;
      _transaksiHariIni = transaksiHariIni;
      _stokMenipis = lowStock.length;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppConstants.dashboardTitle)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView(
                padding: const EdgeInsets.all(AppSpacing.md),
                children: [
                  const Text(
                    'Ringkasan Apotek',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Row(
                    children: [
                      Expanded(
                        child: _SummaryCard(
                          title: 'Total Obat',
                          value: '$_totalObat',
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _SummaryCard(
                          title: 'Transaksi Hari Ini',
                          value: '$_transaksiHariIni',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _SummaryCard(
                    title: 'Stok Menipis',
                    value: '$_stokMenipis obat',
                    highlight: _stokMenipis > 0,
                  ),
                ],
              ),
            ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final bool highlight;

  const _SummaryCard({
    required this.title,
    required this.value,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: highlight ? AppTheme.warning.withValues(alpha: 0.15) : null,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(color: AppTheme.textSecondary)),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
```

## 11. lib/screens/obat/obat_list_screen.dart

```dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/kategori_obat.dart';
import '../../models/obat.dart';
import '../../providers/obat_provider.dart';
import '../../services/kategori_service.dart';
import '../../utils/app_constants.dart';
import '../../utils/theme.dart';

class ObatListScreen extends StatefulWidget {
  const ObatListScreen({super.key});

  @override
  State<ObatListScreen> createState() => _ObatListScreenState();
}

class _ObatListScreenState extends State<ObatListScreen> {
  final TextEditingController _searchController = TextEditingController();
  final _kategoriService = KategoriService();
  List<KategoriObat> _kategoriList = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      context.read<ObatProvider>().load();
      final kategori = await _kategoriService.getAll();
      if (mounted) setState(() => _kategoriList = kategori);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppConstants.obatTitle)),
      body: Consumer<ObatProvider>(
        builder: (context, provider, _) {
          if (provider.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.error != null) {
            return Center(child: Text(provider.error!));
          }
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: TextField(
                  controller: _searchController,
                  decoration: const InputDecoration(
                    labelText: AppConstants.searchObatHint,
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) async {
                    await provider.load(keyword: value.isEmpty ? null : value);
                  },
                ),
              ),
              if (provider.items.isEmpty)
                const Expanded(
                  child: Center(child: Text(AppConstants.noObatData)),
                )
              else
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    itemCount: provider.items.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final obat = provider.items[index];
                      final lowStock = obat.stokTersedia <= obat.stokMinimal;
                      return Card(
                        child: ListTile(
                          title: Text(obat.nama),
                          subtitle: Text(
                            '${obat.kodeObat} • Stok: ${obat.stokTersedia}',
                          ),
                          trailing: Text(
                            'Rp ${obat.hargaJual.toStringAsFixed(0)}',
                            style: TextStyle(
                              color: lowStock ? AppTheme.danger : null,
                            ),
                          ),
                          onTap: () => _showDetail(obat),
                        ),
                      );
                    },
                  ),
                ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showForm(null),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showDetail(Obat obat) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(obat.nama),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Kode: ${obat.kodeObat}'),
            Text('Kategori: ${obat.kategoriNama ?? '-'}'),
            Text('Harga Beli: Rp ${obat.hargaBeli.toStringAsFixed(0)}'),
            Text('Harga Jual: Rp ${obat.hargaJual.toStringAsFixed(0)}'),
            Text('Stok: ${obat.stokTersedia} (ubah lewat menu Stok)'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(AppConstants.closeButton),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _showForm(obat);
            },
            child: const Text(AppConstants.editButton),
          ),
        ],
      ),
    );
  }

  void _showForm(Obat? obat) {
    final namaController = TextEditingController(text: obat?.nama ?? '');
    final kodeController = TextEditingController(text: obat?.kodeObat ?? '');
    final hargaBeliController = TextEditingController(
      text: obat?.hargaBeli.toString() ?? '',
    );
    final hargaJualController = TextEditingController(
      text: obat?.hargaJual.toString() ?? '',
    );
    final stokMinimalController = TextEditingController(
      text: (obat?.stokMinimal ?? 5).toString(),
    );
    int? kategoriId =
        obat?.kategoriId ??
        (_kategoriList.isNotEmpty ? _kategoriList.first.id : null);

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(obat == null ? 'Tambah Obat' : 'Edit Obat'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: namaController,
                  decoration: const InputDecoration(labelText: 'Nama obat'),
                ),
                TextField(
                  controller: kodeController,
                  decoration: const InputDecoration(labelText: 'Kode obat'),
                ),
                DropdownButtonFormField<int>(
                  initialValue: kategoriId,
                  items: _kategoriList
                      .map(
                        (k) =>
                            DropdownMenuItem(value: k.id, child: Text(k.nama)),
                      )
                      .toList(),
                  onChanged: (value) =>
                      setDialogState(() => kategoriId = value),
                  decoration: const InputDecoration(labelText: 'Kategori'),
                ),
                TextField(
                  controller: hargaBeliController,
                  decoration: const InputDecoration(labelText: 'Harga beli'),
                  keyboardType: TextInputType.number,
                ),
                TextField(
                  controller: hargaJualController,
                  decoration: const InputDecoration(labelText: 'Harga jual'),
                  keyboardType: TextInputType.number,
                ),
                TextField(
                  controller: stokMinimalController,
                  decoration: const InputDecoration(
                    labelText: 'Stok minimal (ambang batas warning)',
                  ),
                  keyboardType: TextInputType.number,
                ),
                if (obat == null)
                  const Padding(
                    padding: EdgeInsets.only(top: 8),
                    child: Text(
                      'Stok awal diinput lewat menu Stok setelah obat ini disimpan.',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text(AppConstants.cancelButton),
            ),
            ElevatedButton(
              onPressed: () async {
                if (namaController.text.trim().isEmpty ||
                    kodeController.text.trim().isEmpty ||
                    kategoriId == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Nama, kode, dan kategori wajib diisi'),
                    ),
                  );
                  return;
                }
                final provider = context.read<ObatProvider>();
                final data = Obat(
                  id: obat?.id,
                  nama: namaController.text.trim(),
                  kodeObat: kodeController.text.trim(),
                  kategoriId: kategoriId!,
                  supplierId: obat?.supplierId,
                  hargaBeli: double.tryParse(hargaBeliController.text) ?? 0,
                  hargaJual: double.tryParse(hargaJualController.text) ?? 0,
                  stokMinimal: int.tryParse(stokMinimalController.text) ?? 5,
                  stokTersedia: obat?.stokTersedia ?? 0,
                  createdAt:
                      obat?.createdAt ?? DateTime.now().toIso8601String(),
                );
                try {
                  if (obat == null) {
                    await provider.create(data);
                  } else {
                    await provider.update(data);
                  }
                  if (context.mounted) Navigator.pop(dialogContext);
                } catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(e.toString())));
                  }
                }
              },
              child: const Text(AppConstants.saveButton),
            ),
          ],
        ),
      ),
    );
  }
}
```

## 12. lib/screens/pin/pin_screen.dart

```dart
import 'package:flutter/material.dart';
import '../../services/pin_service.dart';
import '../../utils/app_constants.dart';
import '../../utils/theme.dart';

class PinScreen extends StatefulWidget {
  final bool requireSetup;
  const PinScreen({super.key, this.requireSetup = false});

  @override
  State<PinScreen> createState() => _PinScreenState();
}

class _PinScreenState extends State<PinScreen> {
  final _pinService = PinService();
  final _controller = TextEditingController();
  String _status = AppConstants.pinStatusPrompt;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.requireSetup
              ? AppConstants.pinSetupTitle
              : AppConstants.pinVerifyTitle,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _status,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: AppSpacing.md),
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              obscureText: true,
              maxLength: AppConstants.pinLength,
              decoration: const InputDecoration(
                labelText: AppConstants.pinLabel,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            ElevatedButton(
              onPressed: _submit,
              child: Text(
                widget.requireSetup
                    ? AppConstants.savePinButton
                    : AppConstants.verifyPinButton,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _submit() async {
    final pin = _controller.text;
    if (widget.requireSetup) {
      await _pinService.setPin(pin);
      if (!mounted) return;
      Navigator.pop(context);
      return;
    }

    final valid = await _pinService.verifyPin(pin);
    if (!mounted) return;
    if (valid) {
      Navigator.pop(context, true);
    } else {
      setState(() => _status = AppConstants.pinWrongMessage);
    }
  }
}
```

## 13. lib/screens/transaksi/transaksi_screen.dart

```dart
import 'package:flutter/material.dart';
import '../../models/detail_transaksi.dart';
import '../../models/obat.dart';
import '../../services/obat_service.dart';
import '../../services/transaksi_service.dart';
import '../../utils/app_constants.dart';
import '../../utils/theme.dart';

class _CartItem {
  final Obat obat;
  int jumlah;
  _CartItem({required this.obat, required this.jumlah});
  double get subtotal => obat.hargaJual * jumlah;
}

class TransaksiScreen extends StatefulWidget {
  const TransaksiScreen({super.key});

  @override
  State<TransaksiScreen> createState() => _TransaksiScreenState();
}

class _TransaksiScreenState extends State<TransaksiScreen> {
  final _obatService = ObatService();
  final _transaksiService = TransaksiService();
  final _bayarController = TextEditingController();
  final _jumlahController = TextEditingController(text: '1');

  List<Obat> _obatList = [];
  final List<_CartItem> _cart = [];
  int? _selectedObatId;
  bool _loading = true;

  double get _total => _cart.fold(0, (sum, item) => sum + item.subtotal);

  @override
  void initState() {
    super.initState();
    _loadObat();
  }

  Future<void> _loadObat() async {
    final list = await _obatService.getAll();
    if (!mounted) return;
    setState(() {
      _obatList = list;
      _loading = false;
    });
  }

  void _addToCart() {
    if (_selectedObatId == null) return;
    final obat = _obatList.firstWhere((o) => o.id == _selectedObatId);
    final jumlah = int.tryParse(_jumlahController.text) ?? 0;
    if (jumlah <= 0) return;

    setState(() {
      final existingIndex = _cart.indexWhere((c) => c.obat.id == obat.id);
      if (existingIndex >= 0) {
        _cart[existingIndex].jumlah += jumlah;
      } else {
        _cart.add(_CartItem(obat: obat, jumlah: jumlah));
      }
      _jumlahController.text = '1';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppConstants.transaksiTitle)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    children: [
                      DropdownButtonFormField<int>(
                        initialValue: _selectedObatId,
                        items: _obatList
                            .map(
                              (o) => DropdownMenuItem(
                                value: o.id,
                                child: Text(
                                  '${o.nama} • ${AppConstants.currencySymbol} ${o.hargaJual.toStringAsFixed(0)}',
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: (value) =>
                            setState(() => _selectedObatId = value),
                        decoration: const InputDecoration(
                          labelText: 'Pilih Obat',
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _jumlahController,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                labelText: 'Jumlah',
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          ElevatedButton(
                            onPressed: _addToCart,
                            child: const Text(AppConstants.addToCartButton),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                Expanded(
                  child: _cart.isEmpty
                      ? const Center(child: Text('Belum ada item di keranjang'))
                      : ListView.builder(
                          itemCount: _cart.length,
                          itemBuilder: (context, index) {
                            final item = _cart[index];
                            return ListTile(
                              title: Text(item.obat.nama),
                              subtitle: Text(
                                '${item.jumlah} x ${AppConstants.currencySymbol} ${item.obat.hargaJual.toStringAsFixed(0)}',
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    '${AppConstants.currencySymbol} ${item.subtotal.toStringAsFixed(0)}',
                                  ),
                                  IconButton(
                                    icon: const Icon(
                                      Icons.delete_outline,
                                      color: AppTheme.danger,
                                    ),
                                    onPressed: () =>
                                        setState(() => _cart.removeAt(index)),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                ),
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            '${AppConstants.currencySymbol} ${_total.toStringAsFixed(0)}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      TextField(
                        controller: _bayarController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Jumlah Bayar',
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      ElevatedButton(
                        onPressed: _cart.isEmpty ? null : _submit,
                        child: const Text(AppConstants.submitTransactionButton),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  Future<void> _submit() async {
    final bayar = double.tryParse(_bayarController.text) ?? 0;
    if (bayar < _total) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Jumlah bayar kurang dari total')),
      );
      return;
    }

    try {
      final nomorTransaksi =
          '${AppConstants.transactionPrefix}${DateTime.now().millisecondsSinceEpoch}';
      final items = _cart
          .map(
            (c) => DetailTransaksi(
              transaksiId: 0,
              obatId: c.obat.id!,
              jumlah: c.jumlah,
              hargaSatuan: c.obat.hargaJual,
              subtotal: c.subtotal,
            ),
          )
          .toList();

      await _transaksiService.createTransaksi(
        nomorTransaksi: nomorTransaksi,
        total: _total,
        bayar: bayar,
        items: items,
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Transaksi berhasil disimpan')),
      );
      setState(() {
        _cart.clear();
        _bayarController.clear();
      });
      await _loadObat();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }
}
```

## 14. lib/screens/transaksi/riwayat_screen.dart

```dart
import 'package:flutter/material.dart';
import '../../models/transaksi.dart';
import '../../services/transaksi_service.dart';
import '../../utils/app_constants.dart';
import '../../utils/theme.dart';

class RiwayatScreen extends StatefulWidget {
  const RiwayatScreen({super.key});

  @override
  State<RiwayatScreen> createState() => _RiwayatScreenState();
}

class _RiwayatScreenState extends State<RiwayatScreen> {
  final _service = TransaksiService();
  List<Transaksi> _list = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final list = await _service.getAll();
    if (!mounted) return;
    setState(() {
      _list = list;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppConstants.riwayatTitle)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _list.isEmpty
          ? const Center(child: Text(AppConstants.noTransactionData))
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView.separated(
                padding: const EdgeInsets.all(AppSpacing.md),
                itemCount: _list.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final trx = _list[index];
                  return Card(
                    child: ListTile(
                      title: Text(trx.nomorTransaksi),
                      subtitle: Text(
                        '${trx.tanggal.substring(0, 16).replaceAll('T', ' ')} • ${trx.jumlahItem ?? 0} item',
                      ),
                      trailing: Text(
                        '${AppConstants.currencySymbol} ${trx.total.toStringAsFixed(0)}',
                      ),
                      onTap: () => _showDetail(trx),
                    ),
                  );
                },
              ),
            ),
    );
  }

  void _showDetail(Transaksi trx) async {
    final detail = await _service.getDetail(trx.id!);
    if (!mounted) return;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(trx.nomorTransaksi),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ...detail.map(
                (d) => Text(
                  '${d['nama_obat']} x${d['jumlah']} - Rp ${d['subtotal']}',
                ),
              ),
              const Divider(),
              Text(
                'Total: ${AppConstants.currencySymbol} ${trx.total.toStringAsFixed(0)}',
              ),
              Text(
                'Bayar: ${AppConstants.currencySymbol} ${trx.bayar.toStringAsFixed(0)}',
              ),
              Text(
                'Kembali: ${AppConstants.currencySymbol} ${trx.kembali.toStringAsFixed(0)}',
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }
}
```

---

# Summary of Changes (Diff & Changelog)

## Perubahan utama

1. Struktur aplikasi diperjelas menjadi arsitektur Flutter modular dengan:

- entry point di [lib/main.dart](lib/main.dart),
- layer model di [lib/models](lib/models),
- provider di [lib/providers](lib/providers),
- service dan database di [lib/services](lib/services) dan [lib/database](lib/database),
- UI screen di [lib/screens](lib/screens).

2. Semua string tekstual yang sering dipakai dipindahkan ke konstanta terpusat di [lib/utils/app_constants.dart](lib/utils/app_constants.dart).

3. Database lokal SQLite dibuat dan diinisialisasi melalui [lib/database/database_helper.dart](lib/database/database_helper.dart) dengan tabel:

- kategori_obat,
- supplier,
- obat,
- stok,
- transaksi,
- detail_transaksi.

4. Fitur obat dan transaksi dihubungkan ke service/database sehingga data dapat disimpan dan dibaca secara konsisten.

5. Fitur PIN ditambahkan melalui [lib/screens/pin/pin_screen.dart](lib/screens/pin/pin_screen.dart) dan [lib/services/pin_service.dart](lib/services/pin_service.dart).

6. Fitur backup database ditambahkan melalui [lib/services/backup_service.dart](lib/services/backup_service.dart).

7. Dependency proyek diperbaiki agar Flutter dapat menjalankan `pub get` dan aplikasi dapat diuji.

---

# State & Current Progress

Status aplikasi saat ini:

- Aplikasi Flutter sudah dapat dijalankan dan uji widget berhasil.
- Fitur utama manajemen obat, dashboard, transaksi, PIN, dan backup database sudah tersedia dalam struktur kode yang lebih rapi.
- Beberapa bagian masih dapat dikembangkan lebih lanjut, misalnya validasi input yang lebih kuat, UI yang lebih polished, dan integrasi fitur backup/share yang lebih luas.

Masalah/bug yang masih mungkin perlu diteliti lebih lanjut:

- Beberapa teks UI masih hardcoded di bagian tertentu (misalnya label yang belum dipindahkan ke constants).
- Fitur stok saat ini masih berbasis input manual dan belum terhubung ke alur inventori yang lebih kompleks.
- Backup/restore perlu diuji lebih lanjut pada perangkat nyata.

---

# Next Steps for AI Research

Pertanyaan/arah riset berikut yang bisa dipakai pada sesi berikutnya:

1. Apakah arsitektur saat ini sudah cukup cocok untuk aplikasi apotek yang lebih besar dan kompleks?
2. Bagaimana cara memperbaiki alur stok agar lebih aman dan lebih sesuai dengan logika bisnis apotek?
3. Apakah ada bagian UI yang bisa dirapikan lebih lanjut untuk pengalaman pengguna yang lebih baik?
4. Bagaimana cara menambahkan fitur laporan harian/mingguan dengan data yang sudah ada?
5. Bagaimana cara meningkatkan keamanan PIN dan backup database agar lebih robust?
