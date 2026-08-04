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

  Future<void> importSpreadsheetToDb() async {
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

    final headerMap = _buildHeaderMap(sheet.rows.first);
    final db = await _dbHelper.database;

    await db.transaction((txn) async {
      for (var rowIndex = 1; rowIndex < sheet.rows.length; rowIndex++) {
        final row = sheet.rows[rowIndex];
        if (row.isEmpty) continue;

        final nama = _stringAt(row, headerMap, [
          'nama obat',
          'nama barang',
          'nama',
        ]);
        final kodeObat = _stringAt(row, headerMap, [
          'kode obat',
          'kode',
          'kode_obat',
        ]);
        if (nama == null ||
            nama.isEmpty ||
            kodeObat == null ||
            kodeObat.isEmpty) {
          continue;
        }

        final hargaBeli =
            _doubleAt(row, headerMap, ['hb', 'harga beli', 'harga_beli']) ?? 0;
        final hargaJual =
            _doubleAt(row, headerMap, ['hj', 'harga jual', 'harga_jual']) ?? 0;
        final sisa =
            _intAt(row, headerMap, [
              'sisa',
              'stok tersisa',
              'stok_tersedia',
              'sisa stok',
            ]) ??
            0;
        final stokMinimal =
            _intAt(row, headerMap, ['stok minimal', 'stok_minimal']) ??
            AppConstants.defaultStokMinimal;
        final deskripsi = _stringAt(row, headerMap, ['deskripsi']);

        final existing = await txn.query(
          'obat',
          where: 'kode_obat = ?',
          whereArgs: [kodeObat],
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
          await txn.update(
            'obat',
            values,
            where: 'kode_obat = ?',
            whereArgs: [kodeObat],
          );
        }
      }
    });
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

  Map<String, int> _buildHeaderMap(List<Data?> row) {
    final map = <String, int>{};
    for (var index = 0; index < row.length; index++) {
      final raw = row[index]?.value;
      if (raw == null) continue;
      final key = _normalizeHeader(raw.toString());
      if (key.isEmpty) continue;
      map[key] = index;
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
