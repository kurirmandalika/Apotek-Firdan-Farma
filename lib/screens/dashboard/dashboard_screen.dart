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

class _DashboardScreenState extends State<DashboardScreen>
    with SingleTickerProviderStateMixin {
  final _obatService = ObatService();
  final _transaksiService = TransaksiService();
  final _spreadsheetService = SpreadsheetService();

  int _totalObat = 0;
  int _transaksiHariIni = 0;
  int _stokMenipis = 0;
  bool _loading = true;
  bool _spreadsheetConnected = false;

  late AnimationController _animController;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _load();
    _checkSpreadsheet();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  Future<void> _checkSpreadsheet() async {
    final connected = await _spreadsheetService.hasConnectedSpreadsheet();
    if (!mounted) return;
    setState(() => _spreadsheetConnected = connected);
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    _animController.reset();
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
    _animController.forward();
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final hour = now.hour;
    final String greeting;
    if (hour < 12) {
      greeting = 'Selamat Pagi';
    } else if (hour < 15) {
      greeting = 'Selamat Siang';
    } else if (hour < 18) {
      greeting = 'Selamat Sore';
    } else {
      greeting = 'Selamat Malam';
    }

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: _loading
            ? const Center(
                child: CircularProgressIndicator(
                  color: AppTheme.primary,
                  strokeWidth: 2.5,
                ),
              )
            : RefreshIndicator(
                onRefresh: () async {
                  await _load();
                  await _checkSpreadsheet();
                },
                color: AppTheme.primary,
                child: CustomScrollView(
                  slivers: [
                    // Header
                    SliverToBoxAdapter(child: _buildHeader(greeting)),

                    // Summary cards
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                      ),
                      sliver: SliverList(
                        delegate: SliverChildListDelegate([
                          _buildSummaryRow(),
                          const SizedBox(height: AppSpacing.sm),
                          _buildLowStockCard(),
                          const SizedBox(height: AppSpacing.md),
                          _buildSpreadsheetCard(),
                          const SizedBox(height: AppSpacing.lg),
                        ]),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildHeader(String greeting) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  greeting,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AppTheme.textSecondary,
                    letterSpacing: 0.2,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  AppConstants.appName,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.textPrimary,
                    letterSpacing: -0.8,
                  ),
                ),
              ],
            ),
          ),
          // Sync button
          if (_spreadsheetConnected)
            _ActionChip(
              icon: Icons.sync_rounded,
              label: 'Sync',
              onTap: _syncSpreadsheet,
            ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Ringkasan Hari Ini',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppTheme.textSecondary,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Row(
          children: [
            Expanded(
              child: AnimatedListItem(
                index: 0,
                child: _StatCard(
                  title: 'Total Obat',
                  value: '$_totalObat',
                  icon: Icons.medication_rounded,
                  iconColor: const Color(0xFF6C63FF),
                  iconBg: const Color(0xFF6C63FF),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: AnimatedListItem(
                index: 1,
                child: _StatCard(
                  title: 'Transaksi',
                  value: '$_transaksiHariIni',
                  icon: Icons.receipt_long_rounded,
                  iconColor: AppTheme.primary,
                  iconBg: AppTheme.primary,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildLowStockCard() {
    final isAlert = _stokMenipis > 0;
    return AnimatedListItem(
      index: 2,
      child: Container(
        decoration: BoxDecoration(
          color: isAlert
              ? AppTheme.warning.withValues(alpha: 0.08)
              : AppTheme.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isAlert
                ? AppTheme.warning.withValues(alpha: 0.3)
                : AppTheme.borderLight,
            width: 1,
          ),
        ),
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: isAlert
                    ? AppTheme.warning.withValues(alpha: 0.15)
                    : AppTheme.surfaceVariant,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                isAlert
                    ? Icons.warning_amber_rounded
                    : Icons.inventory_2_rounded,
                color: isAlert ? AppTheme.warning : AppTheme.textSecondary,
                size: 22,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Stok Menipis',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: isAlert
                          ? AppTheme.warning
                          : AppTheme.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '$_stokMenipis obat',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: isAlert ? AppTheme.warning : AppTheme.textPrimary,
                      letterSpacing: -0.5,
                    ),
                  ),
                ],
              ),
            ),
            if (isAlert)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.warning,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'Perlu Restok',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpreadsheetCard() {
    return AnimatedListItem(
      index: 3,
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppTheme.borderLight, width: 1),
        ),
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: _spreadsheetConnected
                        ? AppTheme.primary.withValues(alpha: 0.12)
                        : AppTheme.surfaceVariant,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    _spreadsheetConnected
                        ? Icons.check_circle_rounded
                        : Icons.table_chart_outlined,
                    color: _spreadsheetConnected
                        ? AppTheme.primary
                        : AppTheme.textSecondary,
                    size: 18,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Spreadsheet Excel',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      Text(
                        _spreadsheetConnected
                            ? AppConstants.connectedSpreadsheetMessage
                            : AppConstants.noSpreadsheetConnectedMessage,
                        style: TextStyle(
                          fontSize: 11,
                          color: _spreadsheetConnected
                              ? AppTheme.primary
                              : AppTheme.textSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            if (_spreadsheetConnected) ...[
              const Divider(height: 1),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Expanded(
                    child: _ActionButton(
                      icon: Icons.download_rounded,
                      label: 'Import Ulang',
                      onTap: _importSpreadsheetData,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: _ActionButton(
                      icon: Icons.upload_rounded,
                      label: 'Simpan Excel',
                      onTap: _syncSpreadsheet,
                      isPrimary: true,
                    ),
                  ),
                ],
              ),
            ] else ...[
              const Divider(height: 1),
              const SizedBox(height: AppSpacing.sm),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _connectSpreadsheet,
                  icon: const Icon(Icons.link_rounded, size: 18),
                  label: Text(AppConstants.connectSpreadsheetLabel),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
            ],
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
      setState(() => _spreadsheetConnected = true);
      final provider = context.read<ObatProvider>();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Mengimpor data dari spreadsheet...')),
      );
      final count = await provider.importFromSpreadsheet();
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
      final path = await _spreadsheetService.selectSpreadsheetFile();
      if (path == null) return;
      if (!mounted) return;
      final provider = context.read<ObatProvider>();
      final count = await provider.importFromSpreadsheet(filePath: path);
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

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color iconColor;
  final Color iconBg;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.iconColor,
    required this.iconBg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.borderLight, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: iconBg.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(icon, color: iconBg, size: 22),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            value,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: AppTheme.textPrimary,
              letterSpacing: -1,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isPrimary;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.isPrimary = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        decoration: BoxDecoration(
          color: isPrimary ? AppTheme.primary : AppTheme.surfaceVariant,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 15,
              color: isPrimary ? Colors.white : AppTheme.textSecondary,
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: isPrimary ? Colors.white : AppTheme.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionChip({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: AppTheme.primary.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppTheme.primary.withValues(alpha: 0.25),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 15, color: AppTheme.primary),
            const SizedBox(width: 5),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppTheme.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
