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
