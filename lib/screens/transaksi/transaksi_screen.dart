import 'package:flutter/material.dart';
import '../../models/detail_transaksi.dart';
import '../../services/transaksi_service.dart';
import '../../utils/theme.dart';

class TransaksiScreen extends StatefulWidget {
  const TransaksiScreen({super.key});

  @override
  State<TransaksiScreen> createState() => _TransaksiScreenState();
}

class _TransaksiScreenState extends State<TransaksiScreen> {
  final _service = TransaksiService();
  final _nomorController = TextEditingController(text: 'TRX001');
  final _bayarController = TextEditingController(text: '0');
  final _obatIdController = TextEditingController();
  final _jumlahController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Input Transaksi')),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          children: [
            TextField(
              controller: _nomorController,
              decoration: const InputDecoration(labelText: 'Nomor transaksi'),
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
              controller: _bayarController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Jumlah Bayar'),
            ),
            const SizedBox(height: AppSpacing.md),
            ElevatedButton(
              onPressed: _submit,
              child: const Text('Simpan Transaksi'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _submit() async {
    try {
      final jumlah = int.parse(_jumlahController.text);
      final item = DetailTransaksi(
        transaksiId: 0,
        obatId: int.parse(_obatIdController.text),
        jumlah: jumlah,
        hargaSatuan: 5000.0,
        subtotal: 5000.0 * jumlah,
      );
      await _service.createTransaksi(
        nomorTransaksi: _nomorController.text,
        total: item.subtotal.toDouble(),
        bayar: double.parse(_bayarController.text),
        items: [item],
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Transaksi berhasil disimpan')),
      );
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }
}
