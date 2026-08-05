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
