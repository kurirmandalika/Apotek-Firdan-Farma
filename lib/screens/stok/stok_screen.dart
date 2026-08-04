import 'package:flutter/material.dart';
import '../../models/obat.dart';
import '../../services/obat_service.dart';
import '../../services/spreadsheet_service.dart';
import '../../services/stok_service.dart';
import '../../utils/app_constants.dart';
import '../../utils/theme.dart';

class StokScreen extends StatefulWidget {
  const StokScreen({super.key});

  @override
  State<StokScreen> createState() => _StokScreenState();
}

class _StokScreenState extends State<StokScreen> {
  final _stokService = StokService();
  final _obatService = ObatService();
  final _spreadsheetService = SpreadsheetService();
  final _jumlahController = TextEditingController();
  final _catatanController = TextEditingController();
  String _jenis = 'masuk';

  List<Obat> _obatList = [];
  int? _selectedObatId;
  bool _loading = true;
  bool _spreadsheetConnected = false;

  @override
  void initState() {
    super.initState();
    _loadObat();
    _checkSpreadsheet();
  }

  Future<void> _checkSpreadsheet() async {
    final connected = await _spreadsheetService.hasConnectedSpreadsheet();
    if (!mounted) return;
    setState(() => _spreadsheetConnected = connected);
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
      ).showSnackBar(const SnackBar(content: Text('Stok berhasil diperbarui')));
      _jumlahController.clear();
      _catatanController.clear();
      await _loadObat();
      if (_spreadsheetConnected) {
        try {
          await _spreadsheetService.syncDatabaseToSpreadsheet();
        } catch (_) {
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(AppConstants.spreadsheetSyncFailedMessage),
            ),
          );
        }
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }
}
