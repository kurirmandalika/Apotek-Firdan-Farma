# Source Bundle

## lib/database/database_helper.dart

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

## lib/main.dart

```dart
﻿import 'package:flutter/material.dart';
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
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        transitionBuilder: (child, animation) =>
            FadeTransition(opacity: animation, child: child),
        child: KeyedSubtree(
          key: ValueKey<int>(_currentIndex),
          child: _pages[_currentIndex],
        ),
      ),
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

## lib/models/detail_transaksi.dart

```dart
class DetailTransaksi {
  final int? id;
  final int transaksiId;
  final int obatId;
  final int jumlah;
  final double hargaSatuan;
  final double subtotal;

  DetailTransaksi({
    this.id,
    required this.transaksiId,
    required this.obatId,
    required this.jumlah,
    required this.hargaSatuan,
    required this.subtotal,
  });

  factory DetailTransaksi.fromMap(Map<String, dynamic> map) {
    return DetailTransaksi(
      id: map['id'] as int?,
      transaksiId: map['transaksi_id'] as int,
      obatId: map['obat_id'] as int,
      jumlah: map['jumlah'] as int,
      hargaSatuan: (map['harga_satuan'] as num).toDouble(),
      subtotal: (map['subtotal'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'transaksi_id': transaksiId,
      'obat_id': obatId,
      'jumlah': jumlah,
      'harga_satuan': hargaSatuan,
      'subtotal': subtotal,
    };
  }
}

```

## lib/models/kategori_obat.dart

```dart
class KategoriObat {
  final int? id;
  final String nama;
  final String? deskripsi;

  KategoriObat({this.id, required this.nama, this.deskripsi});

  factory KategoriObat.fromMap(Map<String, dynamic> map) {
    return KategoriObat(
      id: map['id'] as int?,
      nama: map['nama'] as String,
      deskripsi: map['deskripsi'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      'deskripsi': deskripsi,
    };
  }
}

```

## lib/models/obat.dart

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

## lib/models/stok.dart

```dart
class Stok {
  final int? id;
  final int obatId;
  final String jenis;
  final int jumlah;
  final String? catatan;
  final String tanggal;

  Stok({
    this.id,
    required this.obatId,
    required this.jenis,
    required this.jumlah,
    this.catatan,
    required this.tanggal,
  });

  factory Stok.fromMap(Map<String, dynamic> map) {
    return Stok(
      id: map['id'] as int?,
      obatId: map['obat_id'] as int,
      jenis: map['jenis'] as String,
      jumlah: map['jumlah'] as int,
      catatan: map['catatan'] as String?,
      tanggal: map['tanggal'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'obat_id': obatId,
      'jenis': jenis,
      'jumlah': jumlah,
      'catatan': catatan,
      'tanggal': tanggal,
    };
  }
}

```

## lib/models/supplier.dart

```dart
class Supplier {
  final int? id;
  final String nama;
  final String? kontak;
  final String? alamat;

  Supplier({this.id, required this.nama, this.kontak, this.alamat});

  factory Supplier.fromMap(Map<String, dynamic> map) {
    return Supplier(
      id: map['id'] as int?,
      nama: map['nama'] as String,
      kontak: map['kontak'] as String?,
      alamat: map['alamat'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      'kontak': kontak,
      'alamat': alamat,
    };
  }
}

```

## lib/models/transaksi.dart

```dart
class Transaksi {
  final int? id;
  final String nomorTransaksi;
  final double total;
  final double bayar;
  final double kembali;
  final String tanggal;
  final int? jumlahItem;

  Transaksi({
    this.id,
    required this.nomorTransaksi,
    required this.total,
    required this.bayar,
    required this.kembali,
    required this.tanggal,
    this.jumlahItem,
  });

  factory Transaksi.fromMap(Map<String, dynamic> map) {
    return Transaksi(
      id: map['id'] as int?,
      nomorTransaksi: map['nomor_transaksi'] as String,
      total: (map['total'] as num).toDouble(),
      bayar: (map['bayar'] as num).toDouble(),
      kembali: (map['kembali'] as num).toDouble(),
      tanggal: map['tanggal'] as String,
      jumlahItem: map['jumlah_item'] as int?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nomor_transaksi': nomorTransaksi,
      'total': total,
      'bayar': bayar,
      'kembali': kembali,
      'tanggal': tanggal,
      'jumlah_item': jumlahItem,
    };
  }
}

```

## lib/providers/obat_provider.dart

```dart
import 'package:flutter/foundation.dart';
import '../models/obat.dart';
import '../services/obat_service.dart';
import '../services/spreadsheet_service.dart';

class ObatProvider extends ChangeNotifier {
  final ObatService _service = ObatService();
  final SpreadsheetService _spreadsheetService = SpreadsheetService();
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

  Future<int> importFromSpreadsheet() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      final count = await _spreadsheetService.importSpreadsheetToDb();
      _items = await _service.getAll();
      return count;
    } catch (e) {
      _error = e.toString();
      rethrow;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> create(Obat obat) async {
    await _service.insert(obat);
    await _syncSpreadsheet();
    await load();
  }

  Future<void> update(Obat obat) async {
    await _service.update(obat);
    await _syncSpreadsheet();
    await load();
  }

  Future<void> delete(int id) async {
    await _service.delete(id);
    await _syncSpreadsheet();
    await load();
  }

  Future<void> _syncSpreadsheet() async {
    try {
      await _spreadsheetService.syncDatabaseToSpreadsheet();
    } catch (e) {
      debugPrint('Realtime XLSX sync error: $e');
    }
  }
}


```

## lib/screens/dashboard/dashboard_screen.dart

```dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/obat_provider.dart';
import '../../services/obat_service.dart';
import '../../services/spreadsheet_service.dart';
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
  final _spreadsheetService = SpreadsheetService();
  bool _spreadsheetConnected = false;

  @override
  void initState() {
    super.initState();
    _load();
    _checkSpreadsheet();
  }

  Future<void> _checkSpreadsheet() async {
    final connected = await _spreadsheetService.hasConnectedSpreadsheet();
    if (!mounted) return;
    setState(() => _spreadsheetConnected = connected);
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
      appBar: AppBar(
        title: const Text(AppConstants.dashboardTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.sync),
            tooltip: AppConstants.syncSpreadsheetLabel,
            onPressed: _spreadsheetConnected ? _syncSpreadsheet : null,
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: () async {
                await _load();
                await _checkSpreadsheet();
              },
              child: ListView(
                padding: const EdgeInsets.all(AppSpacing.md),
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Expanded(
                        child: Text(
                          'Ringkasan Apotek',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      ElevatedButton.icon(
                        onPressed: _connectSpreadsheet,
                        icon: const Icon(Icons.file_open),
                        label: Text(AppConstants.connectSpreadsheetLabel),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Card(
                    margin: EdgeInsets.zero,
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                _spreadsheetConnected
                                    ? Icons.check_circle
                                    : Icons.warning_amber,
                                color: _spreadsheetConnected
                                    ? Colors.green
                                    : AppTheme.warning,
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              Expanded(
                                child: Text(
                                  _spreadsheetConnected
                                      ? AppConstants.connectedSpreadsheetMessage
                                      : AppConstants
                                            .noSpreadsheetConnectedMessage,
                                  style: TextStyle(
                                    color: _spreadsheetConnected
                                        ? AppTheme.textPrimary
                                        : AppTheme.warning,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (_spreadsheetConnected) ...[
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                OutlinedButton.icon(
                                  onPressed: _importSpreadsheetData,
                                  icon: const Icon(Icons.download),
                                  label: const Text('Import Ulang Excel'),
                                ),
                                const SizedBox(width: 8),
                                OutlinedButton.icon(
                                  onPressed: _syncSpreadsheet,
                                  icon: const Icon(Icons.upload),
                                  label: const Text('Simpan ke Excel'),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Row(
                    children: [
                      Expanded(
                        child: _SummaryCard(
                          title: 'Total Obat',
                          value: '$_totalObat',
                          icon: Icons.medical_services,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _SummaryCard(
                          title: 'Transaksi Hari Ini',
                          value: '$_transaksiHariIni',
                          icon: Icons.point_of_sale,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _SummaryCard(
                    title: 'Stok Menipis',
                    value: '$_stokMenipis obat',
                    highlight: _stokMenipis > 0,
                    icon: Icons.inventory_2,
                  ),
                ],
              ),
            ),
    );
  }

  Future<void> _connectSpreadsheet() async {
    try {
      final path = await _spreadsheetService.connectSpreadsheet();
      if (path == null) return;
      if (!mounted) return;
      setState(() {
        _spreadsheetConnected = true;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Mengimpor data dari spreadsheet...')),
      );

      final count = await context.read<ObatProvider>().importFromSpreadsheet();
      await _load();

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Berhasil mengimpor $count data obat dari Excel!'),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  Future<void> _importSpreadsheetData() async {
    try {
      final count = await context.read<ObatProvider>().importFromSpreadsheet();
      await _load();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Berhasil memperbarui $count data obat dari Excel!'),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Gagal mengimpor Excel: $e')));
    }
  }

  Future<void> _syncSpreadsheet() async {
    try {
      await _spreadsheetService.syncDatabaseToSpreadsheet();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Data aplikasi berhasil disinkronkan ke Excel!'),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal menyinkronkan ke Excel: $e')),
      );
    }
  }
}

class _SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final bool highlight;
  final IconData? icon;

  const _SummaryCard({
    required this.title,
    required this.value,
    this.highlight = false,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: highlight ? AppTheme.warning.withValues(alpha: 0.15) : null,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            if (icon != null)
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.all(12),
                child: Icon(icon, color: AppTheme.primary),
              ),
            if (icon != null) const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(color: AppTheme.textSecondary),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

```

## lib/screens/obat/obat_list_screen.dart

```dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/kategori_obat.dart';
import '../../models/obat.dart';
import '../../providers/obat_provider.dart';
import '../../services/kategori_service.dart';
import '../../services/spreadsheet_service.dart';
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
  final _spreadsheetService = SpreadsheetService();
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

  Future<void> _importFromDevice() async {
    final messenger = ScaffoldMessenger.of(context);
    final provider = context.read<ObatProvider>();
    try {
      final path = await _spreadsheetService.connectSpreadsheet();
      if (path == null) return;
      messenger.showSnackBar(
        const SnackBar(content: Text('Mengimpor data dari file perangkat...')),
      );
      final count = await provider.importFromSpreadsheet();
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(content: Text('Berhasil mengimpor $count data obat dari perangkat!')),
        );
      }
    } catch (e) {
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(content: Text('Gagal mengimpor file: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.obatTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.file_open),
            tooltip: 'Import Excel dari Perangkat',
            onPressed: _importFromDevice,
          ),
        ],
      ),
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
            onPressed: () async {
              final provider = context.read<ObatProvider>();
              final messenger = ScaffoldMessenger.of(context);
              final navigator = Navigator.of(context);

              final confirm = await showDialog<bool>(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text('Hapus Obat'),
                  content: Text('Yakin ingin menghapus ${obat.nama}?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: const Text('Batal'),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.danger,
                      ),
                      onPressed: () => Navigator.pop(context, true),
                      child: const Text('Hapus'),
                    ),
                  ],
                ),
              );
              if (confirm == true) {
                try {
                  await provider.delete(obat.id!);
                  if (mounted) {
                    navigator.pop();
                    messenger.showSnackBar(
                      const SnackBar(content: Text('Obat berhasil dihapus & Excel disinkronkan!')),
                    );
                  }
                } catch (e) {
                  if (mounted) {
                    messenger.showSnackBar(
                      SnackBar(content: Text('Gagal menghapus: $e')),
                    );
                  }
                }
              }
            },
            style: TextButton.styleFrom(foregroundColor: AppTheme.danger),
            child: const Text('Hapus'),
          ),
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

## lib/screens/pin/pin_screen.dart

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

## lib/screens/stok/stok_screen.dart

```dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/obat.dart';
import '../../providers/obat_provider.dart';
import '../../services/obat_service.dart';
import '../../services/stok_service.dart';
import '../../utils/theme.dart';

class StokScreen extends StatefulWidget {
  const StokScreen({super.key});

  @override
  State<StokScreen> createState() => _StokScreenState();
}

class _StokScreenState extends State<StokScreen> {
  final _stokService = StokService();
  final _obatService = ObatService();
  final _jumlahController = TextEditingController();
  final _catatanController = TextEditingController();
  String _jenis = 'masuk';

  List<Obat> _obatList = [];
  int? _selectedObatId;
  bool _loading = true;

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Update Stok')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                children: [
                  DropdownButtonFormField<String>(
                    initialValue: _jenis,
                    items: const [
                      DropdownMenuItem(
                        value: 'masuk',
                        child: Text('Stok Masuk'),
                      ),
                      DropdownMenuItem(
                        value: 'keluar',
                        child: Text('Stok Keluar'),
                      ),
                    ],
                    onChanged: (value) =>
                        setState(() => _jenis = value ?? 'masuk'),
                    decoration: const InputDecoration(
                      labelText: 'Jenis mutasi',
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  DropdownButtonFormField<int>(
                    initialValue: _selectedObatId,
                    items: _obatList
                        .map(
                          (o) => DropdownMenuItem(
                            value: o.id,
                            child: Text('${o.nama} (stok: ${o.stokTersedia})'),
                          ),
                        )
                        .toList(),
                    onChanged: (value) =>
                        setState(() => _selectedObatId = value),
                    decoration: const InputDecoration(labelText: 'Pilih Obat'),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextField(
                    controller: _jumlahController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Jumlah'),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextField(
                    controller: _catatanController,
                    decoration: const InputDecoration(labelText: 'Catatan'),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  ElevatedButton(
                    onPressed: _submit,
                    child: const Text('Simpan Perubahan Stok'),
                  ),
                ],
              ),
            ),
    );
  }

  Future<void> _submit() async {
    if (_selectedObatId == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Pilih obat dulu')));
      return;
    }
    final jumlah = int.tryParse(_jumlahController.text);
    if (jumlah == null || jumlah <= 0) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Jumlah tidak valid')));
      return;
    }
    try {
      await _stokService.updateStok(
        obatId: _selectedObatId!,
        jenis: _jenis,
        jumlah: jumlah,
        catatan: _catatanController.text,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Stok berhasil diperbarui & disinkronkan ke Excel!')));
      _jumlahController.clear();
      _catatanController.clear();
      await _loadObat();
      if (mounted) {
        context.read<ObatProvider>().load();
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }
}


```

## lib/screens/transaksi/riwayat_screen.dart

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

## lib/screens/transaksi/transaksi_screen.dart

```dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/detail_transaksi.dart';
import '../../models/obat.dart';
import '../../providers/obat_provider.dart';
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
        const SnackBar(content: Text('Transaksi berhasil disimpan & disinkronkan ke Excel!')),
      );
      setState(() {
        _cart.clear();
        _bayarController.clear();
      });
      await _loadObat();
      if (mounted) {
        context.read<ObatProvider>().load();
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }
}


```

## lib/services/backup_service.dart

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

## lib/services/kategori_service.dart

```dart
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
```

## lib/services/laporan_service.dart

```dart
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
```

## lib/services/obat_service.dart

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

## lib/services/pin_service.dart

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

## lib/services/spreadsheet_service.dart

```dart
import 'dart:io';

import 'package:excel/excel.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../database/database_helper.dart';
import '../models/obat.dart';
import '../utils/app_constants.dart';

class SpreadsheetService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<String?> getConnectedSpreadsheetPath() async {
    return await _storage.read(key: AppConstants.xlsxPathStorageKey);
  }

  Future<bool> hasConnectedSpreadsheet() async {
    final path = await getConnectedSpreadsheetPath();
    return path != null && path.isNotEmpty && await File(path).exists();
  }

  Future<String?> connectSpreadsheet() async {
    final typeGroup = XTypeGroup(label: 'excel', extensions: ['xlsx']);
    final file = await openFile(acceptedTypeGroups: [typeGroup]);
    if (file == null || file.path.isEmpty) {
      return null;
    }
    await _storage.write(
      key: AppConstants.xlsxPathStorageKey,
      value: file.path,
    );
    return file.path;
  }

  Future<int> importSpreadsheetToDb() async {
    final path = await getConnectedSpreadsheetPath();
    if (path == null || path.isEmpty) {
      throw Exception(AppConstants.noSpreadsheetConnectedMessage);
    }
    final file = File(path);
    if (!await file.exists()) {
      throw Exception('Spreadsheet tidak ditemukan pada path terhubung');
    }

    final bytes = await file.readAsBytes();
    final excel = Excel.decodeBytes(bytes);
    if (excel.tables.isEmpty) {
      throw Exception('Spreadsheet kosong atau tidak valid');
    }

    final sheet = excel.tables.values.first;
    if (sheet.rows.isEmpty) {
      throw Exception('Spreadsheet tidak memiliki data');
    }

    final headerMap = _buildMultiRowHeaderMap(sheet.rows);
    final db = await _dbHelper.database;
    int importedCount = 0;

    final knownUnits = {
      'FLES', 'GR', 'TUBE', 'STRIP', 'SACH', 'TAB', 'TABLET',
      'BOTOL', 'BOX', 'PCS', 'SUPP', 'AMP', 'VIAL', 'KAPLET', 'PIL'
    };

    await db.transaction((txn) async {
      for (var rowIndex = 0; rowIndex < sheet.rows.length; rowIndex++) {
        final row = sheet.rows[rowIndex];
        if (row.isEmpty) continue;

        // Try headerMap extraction first
        String? nama = _stringAt(row, headerMap, ['nama obat', 'nama barang', 'nama']);
        
        // Fallback: check Col B (index 1) & Col C (index 2)
        final valB = _valueAt(row, 1)?.toString().trim();
        final valC = _valueAt(row, 2)?.toString().trim();

        if (valB != null && knownUnits.contains(valB.toUpperCase()) && valC != null && valC.isNotEmpty) {
          nama = valC;
        } else if (valB != null && valB.isNotEmpty && valB.toUpperCase() != 'TOTAL' && valB.toUpperCase() != 'NO') {
          nama = valB;
        } else if (valC != null && valC.isNotEmpty) {
          nama = valC;
        }

        if (nama == null ||
            nama.isEmpty ||
            nama.toUpperCase() == 'NAMA BARANG' ||
            nama.toUpperCase() == 'NAMA OBAT' ||
            nama.toUpperCase() == 'TOTAL' ||
            nama.toUpperCase() == 'NO') {
          continue;
        }

        String? kodeObat = _stringAt(row, headerMap, ['kode obat', 'kode', 'kode_obat']);
        if (kodeObat == null || kodeObat.isEmpty) {
          kodeObat = 'OBT-${(importedCount + 1).toString().padLeft(4, '0')}';
        }

        final hargaBeli = _doubleAt(row, headerMap, ['hb', 'harga beli', 'harga_beli']) ??
            _doubleFromCol(row, 8) ?? 0;
        final hargaJual = _doubleAt(row, headerMap, ['hj', 'harga jual', 'harga_jual']) ??
            _doubleFromCol(row, 21) ?? 0;
        final sisa = _intAt(row, headerMap, ['sisa', 'stok tersisa', 'stok_tersedia', 'sisa stok', 'stok']) ??
            _intFromCol(row, 6) ?? _intFromCol(row, 22) ?? 0;
        final stokMinimal = _intAt(row, headerMap, ['stok minimal', 'stok_minimal']) ??
            AppConstants.defaultStokMinimal;
        final deskripsi = _stringAt(row, headerMap, ['deskripsi', 'satuan']) ??
            (valB != null && knownUnits.contains(valB.toUpperCase()) ? valB : null);

        final existing = await txn.query(
          'obat',
          where: 'kode_obat = ? OR nama = ?',
          whereArgs: [kodeObat, nama],
          limit: 1,
        );

        final values = {
          'nama': nama,
          'kode_obat': kodeObat,
          'kategori_id': 1,
          'supplier_id': null,
          'harga_beli': hargaBeli,
          'harga_jual': hargaJual,
          'stok_minimal': stokMinimal,
          'stok_tersedia': sisa,
          'deskripsi': deskripsi,
          'created_at': DateTime.now().toIso8601String(),
        };

        if (existing.isEmpty) {
          await txn.insert('obat', values);
        } else {
          final existingId = existing.first['id'] as int;
          await txn.update(
            'obat',
            values,
            where: 'id = ?',
            whereArgs: [existingId],
          );
        }
        importedCount++;
      }
    });

    return importedCount;
  }

  Future<String> exportDatabaseToSpreadsheet({String? outputPath}) async {
    final db = await _dbHelper.database;
    final rows = await db.query('obat', orderBy: 'nama ASC');

    final excel = Excel.createExcel();
    final sheetName = excel.tables.keys.first;
    final sheet = excel[sheetName];

    sheet.appendRow([
      'Kode Obat',
      'Nama Obat',
      'Harga Beli',
      'Harga Jual',
      'Stok Tersedia',
      'Stok Minimal',
      'Sisa',
      'Deskripsi',
    ]);

    for (final row in rows) {
      final obat = Obat.fromMap(row);
      sheet.appendRow([
        obat.kodeObat,
        obat.nama,
        obat.hargaBeli,
        obat.hargaJual,
        obat.stokTersedia,
        obat.stokMinimal,
        obat.stokTersedia,
        obat.deskripsi ?? '',
      ]);
    }

    final bytes = excel.encode();
    if (bytes == null) {
      throw Exception('Gagal membuat file spreadsheet');
    }

    final path = outputPath ?? await getConnectedSpreadsheetPath();
    final targetPath = (path != null && path.isNotEmpty)
        ? path
        : p.join(
            (await getTemporaryDirectory()).path,
            'firdan_farma_export_${DateTime.now().millisecondsSinceEpoch}.xlsx',
          );

    final file = File(targetPath);
    await file.writeAsBytes(bytes, flush: true);
    return file.path;
  }

  Future<void> syncDatabaseToSpreadsheet() async {
    if (await hasConnectedSpreadsheet()) {
      await exportDatabaseToSpreadsheet();
    }
  }

  Map<String, int> _buildMultiRowHeaderMap(List<List<Data?>> rows) {
    final map = <String, int>{};
    final maxHeaderRows = rows.length < 5 ? rows.length : 5;
    for (var r = 0; r < maxHeaderRows; r++) {
      final row = rows[r];
      for (var index = 0; index < row.length; index++) {
        final raw = row[index]?.value;
        if (raw == null) continue;
        final key = _normalizeHeader(raw.toString());
        if (key.isEmpty) continue;
        if (!map.containsKey(key)) {
          map[key] = index;
        }
      }
    }
    return map;
  }

  String _normalizeHeader(String value) {
    return value.toLowerCase().trim().replaceAll(RegExp(r'[\s_]+'), ' ');
  }

  String? _stringAt(
    List<Data?> row,
    Map<String, int> headerMap,
    List<String> keys,
  ) {
    for (final key in keys) {
      final index = headerMap[_normalizeHeader(key)];
      if (index == null) continue;
      final raw = _valueAt(row, index);
      if (raw == null) continue;
      final text = raw.toString().trim();
      if (text.isNotEmpty) return text;
    }
    return null;
  }

  int? _intAt(List<Data?> row, Map<String, int> headerMap, List<String> keys) {
    final raw = _valueForKeys(row, headerMap, keys);
    if (raw == null) return null;
    final text = raw.toString().trim();
    if (text.isEmpty) return null;
    return int.tryParse(text.replaceAll(RegExp(r'[^0-9-]'), ''));
  }

  double? _doubleAt(
    List<Data?> row,
    Map<String, int> headerMap,
    List<String> keys,
  ) {
    final raw = _valueForKeys(row, headerMap, keys);
    if (raw == null) return null;
    final text = raw.toString().trim();
    if (text.isEmpty) return null;
    return double.tryParse(
      text.replaceAll(RegExp(r'[^0-9\.,-]'), '').replaceAll(',', '.'),
    );
  }

  double? _doubleFromCol(List<Data?> row, int index) {
    final raw = _valueAt(row, index);
    if (raw == null) return null;
    final text = raw.toString().trim();
    if (text.isEmpty) return null;
    return double.tryParse(
      text.replaceAll(RegExp(r'[^0-9\.,-]'), '').replaceAll(',', '.'),
    );
  }

  int? _intFromCol(List<Data?> row, int index) {
    final raw = _valueAt(row, index);
    if (raw == null) return null;
    final text = raw.toString().trim();
    if (text.isEmpty) return null;
    return int.tryParse(text.replaceAll(RegExp(r'[^0-9-]'), ''));
  }

  dynamic _valueForKeys(
    List<Data?> row,
    Map<String, int> headerMap,
    List<String> keys,
  ) {
    for (final key in keys) {
      final index = headerMap[_normalizeHeader(key)];
      if (index == null) continue;
      final value = _valueAt(row, index);
      if (value != null) return value;
    }
    return null;
  }

  dynamic _valueAt(List<Data?> row, int index) {
    if (index < 0 || index >= row.length) return null;
    return row[index]?.value;
  }
}


```

## lib/services/stok_service.dart

```dart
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


```

## lib/services/supplier_service.dart

```dart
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
```

## lib/services/transaksi_service.dart

```dart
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

```

## lib/utils/app_constants.dart

```dart
class AppConstants {
  static const String appName = 'Firdan Farma';
  static const String appPinStorageKey = 'app_pin';
  static const String databaseFileName = 'apotek.db';
  static const String backupFilePrefix = 'backup_apotek';
  static const String backupShareText = 'Backup database apotek';
  static const String xlsxPathStorageKey = 'xlsx_path';
  static const String connectSpreadsheetLabel = 'Sambungkan Spreadsheet';
  static const String syncSpreadsheetLabel = 'Sinkronkan Spreadsheet';
  static const String importSpreadsheetLabel = 'Impor Spreadsheet';
  static const String exportSpreadsheetLabel = 'Ekspor Spreadsheet';
  static const String connectedSpreadsheetMessage = 'Spreadsheet terhubung';
  static const String noSpreadsheetConnectedMessage = 'Belum ada spreadsheet terhubung';
  static const String spreadsheetSavedMessage = 'Spreadsheet berhasil disimpan';
  static const String spreadsheetImportedMessage = 'Data spreadsheet berhasil disinkronkan';
  static const String spreadsheetSyncFailedMessage = 'Sinkronisasi spreadsheet gagal';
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

## lib/utils/theme.dart

```dart
import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Color(0xFF1E7A4B);
  static const Color secondary = Color(0xFF2E7D32);
  static const Color accent = Color(0xFF0D47A1);
  static const Color danger = Color(0xFFC62828);
  static const Color warning = Color(0xFFF9A825);
  static const Color background = Color(0xFFF5F7FB);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF1F2937);
  static const Color textSecondary = Color(0xFF6B7280);

  static ThemeData lightTheme() {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        brightness: Brightness.light,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        backgroundColor: primary,
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: surface,
        selectedItemColor: primary,
        unselectedItemColor: textSecondary,
        elevation: 8,
      ),
      cardTheme: const CardThemeData(
        color: surface,
        elevation: 4,
        shadowColor: primary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(18)),
        ),
        margin: EdgeInsets.symmetric(vertical: 6, horizontal: 0),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
          elevation: 3,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 14,
          horizontal: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: primary.withValues(alpha: 0.8)),
        ),
      ),
      textTheme: const TextTheme(
        titleLarge: TextStyle(fontWeight: FontWeight.bold, color: textPrimary),
        titleMedium: TextStyle(fontWeight: FontWeight.w600, color: textPrimary),
        bodyMedium: TextStyle(color: textPrimary),
        bodySmall: TextStyle(color: textSecondary),
      ),
    );
  }
}

class AppSpacing {
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
}

```

## lib/widgets/pin_gate.dart

```dart
import 'package:flutter/material.dart';
import '../services/pin_service.dart';
import '../utils/theme.dart';

class PinGate extends StatefulWidget {
  final Widget child;
  const PinGate({super.key, required this.child});

  @override
  State<PinGate> createState() => _PinGateState();
}

class _PinGateState extends State<PinGate> {
  final _pinService = PinService();
  final _controller = TextEditingController();
  bool _unlocked = false;
  String? _error;

  Future<void> _verify() async {
    final valid = await _pinService.verifyPin(_controller.text);
    if (!mounted) return;
    if (valid) {
      setState(() => _unlocked = true);
    } else {
      setState(() => _error = 'PIN salah');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_unlocked) return widget.child;

    return Scaffold(
      appBar: AppBar(title: const Text('Verifikasi PIN')),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.lock_outline, size: 48, color: AppTheme.textSecondary),
            const SizedBox(height: AppSpacing.md),
            const Text('Halaman ini khusus owner, masukkan PIN'),
            const SizedBox(height: AppSpacing.md),
            TextField(
              controller: _controller,
              obscureText: true,
              keyboardType: TextInputType.number,
              maxLength: 6,
              decoration: InputDecoration(labelText: 'PIN', errorText: _error),
              onSubmitted: (_) => _verify(),
            ),
            ElevatedButton(onPressed: _verify, child: const Text('Buka')),
          ],
        ),
      ),
    );
  }
}
```

## pubspec.yaml

```yaml
name: firdan_farma
description: "A new Flutter project."
# The following line prevents the package from being accidentally published to
# pub.dev using `flutter pub publish`. This is preferred for private packages.
publish_to: "none" # Remove this line if you wish to publish to pub.dev

# The following defines the version and build number for your application.
# A version number is three numbers separated by dots, like 1.2.43
# followed by an optional build number separated by a +.
# Both the version and the builder number may be overridden in flutter
# build by specifying --build-name and --build-number, respectively.
# In Android, build-name is used as versionName while build-number used as versionCode.
# Read more about Android versioning at https://developer.android.com/studio/publish/versioning
# In iOS, build-name is used as CFBundleShortVersionString while build-number is used as CFBundleVersion.
# Read more about iOS versioning at
# https://developer.apple.com/library/archive/documentation/General/Reference/InfoPlistKeyReference/Articles/CoreFoundationKeys.html
# In Windows, build-name is used as the major, minor, and patch parts
# of the product and file versions while build-number is used as the build suffix.
version: 1.0.0+1

environment:
  sdk: ^3.11.1

# Dependencies specify other packages that your package needs in order to work.
# To automatically upgrade your package dependencies to the latest versions
# consider running `flutter pub upgrade --major-versions`. Alternatively,
# dependencies can be manually updated by changing the version numbers below to
# the latest version available on pub.dev. To see which dependencies have newer
# versions available, run `flutter pub outdated`.
dependencies:
  flutter:
    sdk: flutter

  cupertino_icons: ^1.0.8
  sqflite: ^2.4.2+1
  path_provider: 2.1.6
  flutter_secure_storage: ^10.3.1
  provider: ^6.1.5+1
  share_plus: ^12.0.2
  intl: ^0.20.3
  path: ^1.9.1
  excel: ^2.1.0
  file_selector: ^1.1.0

dev_dependencies:
  flutter_test:
    sdk: flutter

  # The "flutter_lints" package below contains a set of recommended lints to
  # encourage good coding practices. The lint set provided by the package is
  # activated in the `analysis_options.yaml` file located at the root of your
  # package. See that file for information about deactivating specific lint
  # rules and activating additional ones.
  flutter_lints: ^6.0.0

# For information on the generic Dart part of this file, see the
# following page: https://dart.dev/tools/pub/pubspec

# The following section is specific to Flutter packages.
flutter:
  # The following line ensures that the Material Icons font is
  # included with your application, so that you can use the icons in
  # the material Icons class.
  uses-material-design: true

  # To add assets to your application, add an assets section, like this:
  # assets:
  #   - images/a_dot_burr.jpeg
  #   - images/a_dot_ham.jpeg

  # An image asset can refer to one or more resolution-specific "variants", see
  # https://flutter.dev/to/resolution-aware-images

  # For details regarding adding assets from package dependencies, see
  # https://flutter.dev/to/asset-from-package

  # To add custom fonts to your application, add a fonts section here,
  # in this "flutter" section. Each entry in this list should have a
  # "family" key with the font family name, and a "fonts" key with a
  # list giving the asset and other descriptors for the font. For
  # example:
  # fonts:
  #   - family: Schyler
  #     fonts:
  #       - asset: fonts/Schyler-Regular.ttf
  #       - asset: fonts/Schyler-Italic.ttf
  #         style: italic
  #   - family: Trajan Pro
  #     fonts:
  #       - asset: fonts/TrajanPro.ttf
  #       - asset: fonts/TrajanPro_Bold.ttf
  #         weight: 700
  #
  # For details regarding fonts from package dependencies,
  # see https://flutter.dev/to/font-from-package

```
