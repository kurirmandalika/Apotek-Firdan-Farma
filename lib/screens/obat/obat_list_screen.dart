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
      final path = await _spreadsheetService.selectSpreadsheetFile();
      if (path == null) return;
      messenger.showSnackBar(
        const SnackBar(content: Text('Mengimpor data dari file perangkat...')),
      );
      final count = await provider.importFromSpreadsheet(filePath: path);
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              'Berhasil mengimpor $count data obat dari perangkat!',
            ),
          ),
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
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.sm,
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      AppConstants.obatTitle,
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.textPrimary,
                        letterSpacing: -0.8,
                      ),
                    ),
                  ),
                  // Import button
                  GestureDetector(
                    onTap: _importFromDevice,
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppTheme.surface,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppTheme.borderLight),
                      ),
                      child: const Icon(
                        Icons.file_open_outlined,
                        color: AppTheme.textSecondary,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Search bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: AppConstants.searchObatHint,
                  prefixIcon: const Icon(
                    Icons.search_rounded,
                    color: AppTheme.textSecondary,
                    size: 20,
                  ),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(
                            Icons.close_rounded,
                            size: 18,
                            color: AppTheme.textSecondary,
                          ),
                          onPressed: () {
                            _searchController.clear();
                            context.read<ObatProvider>().load();
                          },
                        )
                      : null,
                ),
                onChanged: (value) async {
                  setState(() {}); // refresh suffix icon
                  await context.read<ObatProvider>().load(
                    keyword: value.isEmpty ? null : value,
                  );
                },
              ),
            ),
            const SizedBox(height: AppSpacing.sm),

            // List
            Expanded(
              child: Consumer<ObatProvider>(
                builder: (context, provider, _) {
                  if (provider.loading) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: AppTheme.primary,
                        strokeWidth: 2.5,
                      ),
                    );
                  }
                  if (provider.error != null) {
                    return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.error_outline_rounded,
                            size: 48,
                            color: AppTheme.textTertiary,
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Text(
                            provider.error!,
                            style: const TextStyle(
                              color: AppTheme.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                  if (provider.items.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 72,
                            height: 72,
                            decoration: BoxDecoration(
                              color: AppTheme.surfaceVariant,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Icon(
                              Icons.medication_outlined,
                              size: 36,
                              color: AppTheme.textTertiary,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          const Text(
                            AppConstants.noObatData,
                            style: TextStyle(
                              color: AppTheme.textSecondary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                  return ListView.separated(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.md,
                      0,
                      AppSpacing.md,
                      AppSpacing.xl,
                    ),
                    itemCount: provider.items.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: AppSpacing.xs),
                    itemBuilder: (context, index) {
                      final obat = provider.items[index];
                      final lowStock = obat.stokTersedia <= obat.stokMinimal;
                      return AnimatedListItem(
                        index: index,
                        child: _ObatCard(
                          obat: obat,
                          lowStock: lowStock,
                          onTap: () => _showDetail(obat),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showForm(null),
        child: const Icon(Icons.add_rounded),
      ),
    );
  }

  void _showDetail(Obat obat) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _ObatDetailSheet(
        obat: obat,
        onEdit: () {
          Navigator.pop(context);
          _showForm(obat);
        },
        onDelete: () => _deleteObat(obat),
      ),
    );
  }

  Future<void> _deleteObat(Obat obat) async {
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
            child: const Text(AppConstants.cancelButton),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.danger),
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
            const SnackBar(content: Text('Obat berhasil dihapus!')),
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
      text: (obat?.stokMinimal ?? AppConstants.defaultStokMinimal).toString(),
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
              mainAxisSize: MainAxisSize.min,
              children: [
                _FormField(
                  controller: namaController,
                  label: 'Nama obat',
                  icon: Icons.medication_outlined,
                ),
                const SizedBox(height: AppSpacing.sm),
                _FormField(
                  controller: kodeController,
                  label: 'Kode obat',
                  icon: Icons.qr_code_rounded,
                ),
                const SizedBox(height: AppSpacing.sm),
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
                  decoration: const InputDecoration(
                    labelText: 'Kategori',
                    prefixIcon: Icon(Icons.category_outlined, size: 18),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                _FormField(
                  controller: hargaBeliController,
                  label: 'Harga beli',
                  icon: Icons.shopping_cart_outlined,
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: AppSpacing.sm),
                _FormField(
                  controller: hargaJualController,
                  label: 'Harga jual',
                  icon: Icons.sell_outlined,
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: AppSpacing.sm),
                _FormField(
                  controller: stokMinimalController,
                  label: 'Stok minimal (ambang batas warning)',
                  icon: Icons.warning_amber_outlined,
                  keyboardType: TextInputType.number,
                ),
                if (obat == null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppTheme.primary.withValues(alpha: 0.06),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.info_outline_rounded,
                          size: 15,
                          color: AppTheme.primary,
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Stok awal diinput lewat menu Stok setelah obat ini disimpan.',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppTheme.primary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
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
                  stokMinimal:
                      int.tryParse(stokMinimalController.text) ??
                      AppConstants.defaultStokMinimal,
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

class _ObatCard extends StatelessWidget {
  final Obat obat;
  final bool lowStock;
  final VoidCallback onTap;

  const _ObatCard({
    required this.obat,
    required this.lowStock,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.md),
      borderColor: lowStock ? AppTheme.danger.withValues(alpha: 0.3) : null,
      color: lowStock
          ? AppTheme.danger.withValues(alpha: 0.04)
          : AppTheme.surface,
      child: Row(
        children: [
          // Icon kategori
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: AppTheme.primary.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(13),
            ),
            child: const Icon(
              Icons.medication_rounded,
              color: AppTheme.primary,
              size: 22,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  obat.nama,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 3),
                Row(
                  children: [
                    Text(
                      obat.kodeObat,
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppTheme.textTertiary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Text(
                      '•',
                      style: TextStyle(
                        color: AppTheme.textTertiary,
                        fontSize: 11,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: lowStock
                            ? AppTheme.danger.withValues(alpha: 0.12)
                            : AppTheme.surfaceVariant,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Text(
                        'Stok: ${obat.stokTersedia}',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: lowStock
                              ? AppTheme.danger
                              : AppTheme.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${AppConstants.currencySymbol} ${_formatNumber(obat.hargaJual)}',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary,
                ),
              ),
              const SizedBox(height: 3),
              const Icon(
                Icons.chevron_right_rounded,
                size: 18,
                color: AppTheme.textTertiary,
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatNumber(double n) {
    if (n >= 1000) {
      return n
          .toStringAsFixed(0)
          .replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (m) => '.');
    }
    return n.toStringAsFixed(0);
  }
}

class _ObatDetailSheet extends StatelessWidget {
  final Obat obat;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _ObatDetailSheet({
    required this.obat,
    required this.onEdit,
    required this.onDelete,
  });

  String _formatRp(double n) =>
      '${AppConstants.currencySymbol} ${n.toStringAsFixed(0).replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (m) => '.')}';

  @override
  Widget build(BuildContext context) {
    final lowStock = obat.stokTersedia <= obat.stokMinimal;
    return Container(
      decoration: const BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Container(
            margin: const EdgeInsets.only(top: 12, bottom: 8),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppTheme.borderLight,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.sm,
              AppSpacing.lg,
              AppSpacing.lg,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: AppTheme.primary.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const Icon(
                        Icons.medication_rounded,
                        color: AppTheme.primary,
                        size: 26,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            obat.nama,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: AppTheme.textPrimary,
                              letterSpacing: -0.3,
                            ),
                          ),
                          Text(
                            '${obat.kodeObat} • ${obat.kategoriNama ?? '-'}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                const Divider(height: 1),
                const SizedBox(height: AppSpacing.md),

                // Info rows
                _InfoRow(
                  label: 'Harga Beli',
                  value: _formatRp(obat.hargaBeli),
                  icon: Icons.shopping_cart_outlined,
                ),
                _InfoRow(
                  label: 'Harga Jual',
                  value: _formatRp(obat.hargaJual),
                  icon: Icons.sell_outlined,
                ),
                _InfoRow(
                  label: 'Stok Tersedia',
                  value: '${obat.stokTersedia} unit',
                  icon: Icons.inventory_2_outlined,
                  valueColor: lowStock ? AppTheme.danger : null,
                ),
                _InfoRow(
                  label: 'Stok Minimal',
                  value: '${obat.stokMinimal} unit',
                  icon: Icons.warning_amber_outlined,
                ),
                if (obat.deskripsi != null && obat.deskripsi!.isNotEmpty)
                  _InfoRow(
                    label: 'Deskripsi',
                    value: obat.deskripsi!,
                    icon: Icons.notes_rounded,
                  ),

                const SizedBox(height: AppSpacing.md),
                Row(
                  children: [
                    // Hapus
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: onDelete,
                        icon: const Icon(
                          Icons.delete_outline_rounded,
                          size: 16,
                        ),
                        label: const Text('Hapus'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppTheme.danger,
                          side: const BorderSide(color: AppTheme.danger),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    // Edit
                    Expanded(
                      flex: 2,
                      child: ElevatedButton.icon(
                        onPressed: onEdit,
                        icon: const Icon(Icons.edit_rounded, size: 16),
                        label: const Text(AppConstants.editButton),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color? valueColor;

  const _InfoRow({
    required this.label,
    required this.value,
    required this.icon,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          Icon(icon, size: 16, color: AppTheme.textTertiary),
          const SizedBox(width: 10),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              color: AppTheme.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
          const Spacer(),
          Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: valueColor ?? AppTheme.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _FormField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData icon;
  final TextInputType keyboardType;

  const _FormField({
    required this.controller,
    required this.label,
    required this.icon,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, size: 18),
      ),
    );
  }
}
