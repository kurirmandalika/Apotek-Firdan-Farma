import 'package:flutter/material.dart';
import '../../services/stok_service.dart';
import '../../utils/theme.dart';

class StokScreen extends StatefulWidget {
  const StokScreen({super.key});

  @override
  State<StokScreen> createState() => _StokScreenState();
}

class _StokScreenState extends State<StokScreen> {
  final _service = StokService();
  final _obatIdController = TextEditingController();
  final _jumlahController = TextEditingController();
  final _catatanController = TextEditingController();
  String _jenis = 'masuk';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Update Stok')),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              initialValue: _jenis,
              items: const [
                DropdownMenuItem(value: 'masuk', child: Text('Stok Masuk')),
                DropdownMenuItem(value: 'keluar', child: Text('Stok Keluar')),
              ],
              onChanged: (value) => setState(() => _jenis = value ?? 'masuk'),
              decoration: const InputDecoration(labelText: 'Jenis mutasi'),
            ),
            const SizedBox(height: AppSpacing.md),
            TextField(
              controller: _obatIdController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'ID Obat'),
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
    try {
      await _service.updateStok(
        obatId: int.parse(_obatIdController.text),
        jenis: _jenis,
        jumlah: int.parse(_jumlahController.text),
        catatan: _catatanController.text,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Stok berhasil diperbarui')));
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }
}
