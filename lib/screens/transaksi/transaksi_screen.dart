import 'package:flutter/material.dart';
import '../../models/detail_transaksi.dart';
import '../../models/obat.dart';
import '../../services/obat_service.dart';
import '../../services/spreadsheet_service.dart';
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
  final _spreadsheetService = SpreadsheetService();
  final _bayarController = TextEditingController();
  final _jumlahController = TextEditingController(text: '1');

  List<Obat> _obatList = [];
  final List<_CartItem> _cart = [];
  int? _selectedObatId;
  bool _loading = true;
  bool _spreadsheetConnected = false;

  double get _total => _cart.fold(0, (sum, item) => sum + item.subtotal);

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
