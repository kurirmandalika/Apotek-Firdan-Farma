import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/obat.dart';
import '../../providers/obat_provider.dart';
import '../../services/obat_service.dart';
import '../../services/stok_service.dart';
import '../../utils/theme.dart';

class StokScreen extends StatefulWidget {
  const StokScreen({super.key});

  @override
  State<StokScreen> createState() => _StokScreenState();
}

class _StokScreenState extends State<StokScreen> {
  final _stokService = StokService();
  final _obatService = ObatService();
  final _jumlahController = TextEditingController();
  final _catatanController = TextEditingController();
  String _jenis = 'masuk';

  List<Obat> _obatList = [];
  int? _selectedObatId;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadObat();
  }

  @override
  void dispose() {
    _jumlahController.dispose();
    _catatanController.dispose();
    super.dispose();
  }

  Future<void> _loadObat() async {
    final list = await _obatService.getAll();
    if (!mounted) return;
    setState(() {
      _obatList = list;
      _loading = false;
    });
  }

  Obat? get _selectedObat =>
      _selectedObatId != null
          ? _obatList.firstWhere(
              (o) => o.id == _selectedObatId,
              orElse: () => _obatList.first,
            )
          : null;

  @override
  Widget build(BuildContext context) {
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
            : CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.md,
                        AppSpacing.lg,
                        AppSpacing.md,
                        AppSpacing.lg,
                      ),
                      child: const Text(
                        'Update Stok',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.textPrimary,
                          letterSpacing: -0.8,
                        ),
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                    ),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        // Jenis Toggle
                        _buildJenisToggle(),
                        const SizedBox(height: AppSpacing.md),

                        // Pilih obat
                        _buildObatDropdown(),
                        const SizedBox(height: AppSpacing.md),

                        // Stok tersedia info (jika ada obat dipilih)
                        if (_selectedObat != null)
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 200),
                            child: _buildStokInfo(_selectedObat!),
                          ),
                        if (_selectedObat != null)
                          const SizedBox(height: AppSpacing.md),

                        // Jumlah
                        TextField(
                          controller: _jumlahController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: 'Jumlah',
                            prefixIcon: Icon(
                              _jenis == 'masuk'
                                  ? Icons.add_circle_outline_rounded
                                  : Icons.remove_circle_outline_rounded,
                              size: 18,
                              color: _jenis == 'masuk'
                                  ? AppTheme.primary
                                  : AppTheme.danger,
                            ),
                            suffixText: 'unit',
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),

                        // Catatan
                        TextField(
                          controller: _catatanController,
                          decoration: const InputDecoration(
                            labelText: 'Catatan (opsional)',
                            prefixIcon: Icon(
                              Icons.notes_rounded,
                              size: 18,
                            ),
                          ),
                          maxLines: 2,
                        ),
                        const SizedBox(height: AppSpacing.xl),

                        // Submit button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _submit,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _jenis == 'masuk'
                                  ? AppTheme.primary
                                  : AppTheme.danger,
                              padding: const EdgeInsets.symmetric(vertical: 18),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  _jenis == 'masuk'
                                      ? Icons.add_circle_rounded
                                      : Icons.remove_circle_rounded,
                                  size: 18,
                                ),
                                const SizedBox(width: 8),
                                const Text('Simpan Perubahan Stok'),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xl),
                      ]),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildJenisToggle() {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: AppTheme.surfaceVariant,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(4),
      child: Row(
        children: [
          Expanded(
            child: _ToggleButton(
              label: 'Stok Masuk',
              icon: Icons.arrow_downward_rounded,
              isSelected: _jenis == 'masuk',
              color: AppTheme.primary,
              onTap: () => setState(() => _jenis = 'masuk'),
            ),
          ),
          Expanded(
            child: _ToggleButton(
              label: 'Stok Keluar',
              icon: Icons.arrow_upward_rounded,
              isSelected: _jenis == 'keluar',
              color: AppTheme.danger,
              onTap: () => setState(() => _jenis = 'keluar'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildObatDropdown() {
    return DropdownButtonFormField<int>(
      initialValue: _selectedObatId,
      items: _obatList
          .map(
            (o) => DropdownMenuItem(
              value: o.id,
              child: Text(o.nama, overflow: TextOverflow.ellipsis),
            ),
          )
          .toList(),
      onChanged: (value) => setState(() => _selectedObatId = value),
      decoration: const InputDecoration(
        labelText: 'Pilih Obat',
        prefixIcon: Icon(Icons.medication_outlined, size: 18),
      ),
      isExpanded: true,
    );
  }

  Widget _buildStokInfo(Obat obat) {
    final lowStock = obat.stokTersedia <= obat.stokMinimal;
    return Container(
      key: ValueKey(obat.id),
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: lowStock
            ? AppTheme.warning.withValues(alpha: 0.08)
            : AppTheme.primary.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: lowStock
              ? AppTheme.warning.withValues(alpha: 0.3)
              : AppTheme.primary.withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        children: [
          Icon(
            lowStock ? Icons.warning_amber_rounded : Icons.inventory_2_rounded,
            size: 18,
            color: lowStock ? AppTheme.warning : AppTheme.primary,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Stok saat ini: ${obat.stokTersedia} unit'
              '${lowStock ? ' (menipis!)' : ''}',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: lowStock ? AppTheme.warning : AppTheme.primary,
              ),
            ),
          ),
        ],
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
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Stok berhasil diperbarui!'),
        ),
      );
      _jumlahController.clear();
      _catatanController.clear();
      setState(() => _selectedObatId = null);
      await _loadObat();
      if (mounted) {
        context.read<ObatProvider>().load();
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }
}

class _ToggleButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final Color color;
  final VoidCallback onTap;

  const _ToggleButton({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.surface : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 16,
              color: isSelected ? color : AppTheme.textTertiary,
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected ? color : AppTheme.textTertiary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
