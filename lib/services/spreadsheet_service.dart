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

  Future<String?> selectSpreadsheetFile({bool save = false}) async {
    final typeGroup = XTypeGroup(label: 'excel', extensions: ['xlsx']);
    final file = await openFile(acceptedTypeGroups: [typeGroup]);
    if (file == null || file.path.isEmpty) {
      return null;
    }
    if (save) {
      await _storage.write(
        key: AppConstants.xlsxPathStorageKey,
        value: file.path,
      );
    }
    return file.path;
  }

  Future<String?> connectSpreadsheet() async {
    return selectSpreadsheetFile(save: true);
  }

  Future<int> importSpreadsheetToDb({String? filePath}) async {
    final path = filePath ?? await getConnectedSpreadsheetPath();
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
      'FLES',
      'GR',
      'TUBE',
      'STRIP',
      'SACH',
      'TAB',
      'TABLET',
      'BOTOL',
      'BOX',
      'PCS',
      'SUPP',
      'AMP',
      'VIAL',
      'KAPLET',
      'PIL',
    };

    await db.transaction((txn) async {
      for (var rowIndex = 0; rowIndex < sheet.rows.length; rowIndex++) {
        final row = sheet.rows[rowIndex];
        if (row.isEmpty) continue;

        // Try headerMap extraction first
        String? nama = _stringAt(row, headerMap, [
          'nama obat',
          'nama barang',
          'nama',
        ]);

        // Fallback: check Col B (index 1) & Col C (index 2)
        final valB = _valueAt(row, 1)?.toString().trim();
        final valC = _valueAt(row, 2)?.toString().trim();

        if (valB != null &&
            knownUnits.contains(valB.toUpperCase()) &&
            valC != null &&
            valC.isNotEmpty) {
          nama = valC;
        } else if (valB != null &&
            valB.isNotEmpty &&
            valB.toUpperCase() != 'TOTAL' &&
            valB.toUpperCase() != 'NO') {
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

        String? kodeObat = _stringAt(row, headerMap, [
          'kode obat',
          'kode',
          'kode_obat',
        ]);
        if (kodeObat == null || kodeObat.isEmpty) {
          kodeObat = 'OBT-${(importedCount + 1).toString().padLeft(4, '0')}';
        }

        final hargaBeli =
            _doubleAt(row, headerMap, ['hb', 'harga beli', 'harga_beli']) ??
            _doubleFromCol(row, 8) ??
            0;
        final hargaJual =
            _doubleAt(row, headerMap, ['hj', 'harga jual', 'harga_jual']) ??
            _doubleFromCol(row, 21) ??
            0;
        final sisa =
            _intAt(row, headerMap, [
              'sisa',
              'stok tersisa',
              'stok_tersedia',
              'sisa stok',
              'stok',
            ]) ??
            _intFromCol(row, 6) ??
            _intFromCol(row, 22) ??
            0;
        final stokMinimal =
            _intAt(row, headerMap, ['stok minimal', 'stok_minimal']) ??
            AppConstants.defaultStokMinimal;
        final deskripsi =
            _stringAt(row, headerMap, ['deskripsi', 'satuan']) ??
            (valB != null && knownUnits.contains(valB.toUpperCase())
                ? valB
                : null);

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
