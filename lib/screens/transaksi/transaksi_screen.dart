import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/detail_transaksi.dart';
import '../../models/obat.dart';
import '../../providers/obat_provider.dart';
import '../../services/obat_service.dart';
import '../../services/transaksi_service.dart';
import '../../utils/app_constants.dart';
import '../../utils/theme.dart';
import '../transaksi/riwayat_screen.dart';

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
  final _bayarController = TextEditingController();
  final _jumlahController = TextEditingController(text: '1');

  List<Obat> _obatList = [];
  final List<_CartItem> _cart = [];
  int? _selectedObatId;
  bool _loading = true;

  double get _total => _cart.fold(0, (sum, item) => sum + item.subtotal);
  double get _kembali {
    final bayar = double.tryParse(_bayarController.text) ?? 0;
    return bayar - _total;
  }

  @override
  void initState() {
    super.initState();
    _loadObat();
    _bayarController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _bayarController.dispose();
    _jumlahController.dispose();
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

  String _formatRp(double n) =>
      '${AppConstants.currencySymbol} ${n.toStringAsFixed(0).replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (m) => '.')}';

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
            : Column(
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
                            AppConstants.transaksiTitle,
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.w800,
                              color: AppTheme.textPrimary,
                              letterSpacing: -0.8,
                            ),
                          ),
                        ),
                        // Riwayat button
                        GestureDetector(
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const RiwayatScreen(),
                            ),
                          ),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.surface,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: AppTheme.borderLight),
                            ),
                            child: const Row(
                              children: [
                                Icon(
                                  Icons.history_rounded,
                                  size: 16,
                                  color: AppTheme.textSecondary,
                                ),
                                SizedBox(width: 5),
                                Text(
                                  'Riwayat',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: AppTheme.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Input section
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      decoration: BoxDecoration(
                        color: AppTheme.surface,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppTheme.borderLight),
                      ),
                      child: Column(
                        children: [
                          DropdownButtonFormField<int>(
                            initialValue: _selectedObatId,
                            items: _obatList
                                .map(
                                  (o) => DropdownMenuItem(
                                    value: o.id,
                                    child: Text(
                                      '${o.nama} • ${_formatRp(o.hargaJual)}',
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                )
                                .toList(),
                            onChanged: (value) =>
                                setState(() => _selectedObatId = value),
                            decoration: const InputDecoration(
                              labelText: 'Pilih Obat',
                              prefixIcon: Icon(
                                Icons.medication_outlined,
                                size: 18,
                              ),
                            ),
                            isExpanded: true,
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
                                    prefixIcon: Icon(
                                      Icons.numbers_rounded,
                                      size: 18,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              ElevatedButton(
                                onPressed: _addToCart,
                                style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 16,
                                  ),
                                ),
                                child: const Text(AppConstants.addToCartButton),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),

                  // Cart header
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                    ),
                    child: Row(
                      children: [
                        const Text(
                          'Keranjang',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        if (_cart.isNotEmpty) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.primary,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              '${_cart.length}',
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),

                  // Cart list
                  Expanded(
                    child: _cart.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 60,
                                  height: 60,
                                  decoration: BoxDecoration(
                                    color: AppTheme.surfaceVariant,
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: const Icon(
                                    Icons.shopping_cart_outlined,
                                    size: 28,
                                    color: AppTheme.textTertiary,
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.sm),
                                const Text(
                                  'Belum ada item di keranjang',
                                  style: TextStyle(
                                    color: AppTheme.textSecondary,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.md,
                            ),
                            itemCount: _cart.length,
                            itemBuilder: (context, index) {
                              final item = _cart[index];
                              return AnimatedListItem(
                                index: index,
                                child: _CartItemCard(
                                  item: item,
                                  onDelete: () =>
                                      setState(() => _cart.removeAt(index)),
                                  onIncrement: () =>
                                      setState(() => item.jumlah++),
                                  onDecrement: () {
                                    if (item.jumlah > 1) {
                                      setState(() => item.jumlah--);
                                    }
                                  },
                                  formatRp: _formatRp,
                                ),
                              );
                            },
                          ),
                  ),

                  // Payment section
                  if (_cart.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      decoration: const BoxDecoration(
                        color: AppTheme.surface,
                        border: Border(
                          top: BorderSide(color: AppTheme.borderLight),
                        ),
                      ),
                      child: Column(
                        children: [
                          // Total row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Total',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: AppTheme.textSecondary,
                                ),
                              ),
                              Text(
                                _formatRp(_total),
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w800,
                                  color: AppTheme.textPrimary,
                                  letterSpacing: -0.5,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: _bayarController,
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    labelText: 'Jumlah Bayar',
                                    prefixIcon: const Icon(
                                      Icons.payments_outlined,
                                      size: 18,
                                    ),
                                    suffixText: _kembali >= 0 &&
                                            _bayarController.text.isNotEmpty
                                        ? 'Kembali ${_formatRp(_kembali)}'
                                        : null,
                                    suffixStyle: const TextStyle(
                                      color: AppTheme.primary,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              ElevatedButton(
                                onPressed: _cart.isEmpty ? null : _submit,
                                style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 18,
                                  ),
                                ),
                                child: const Text(
                                  AppConstants.submitTransactionButton,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                ],
              ),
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
        const SnackBar(content: Text('Transaksi berhasil disimpan!')),
      );
      setState(() {
        _cart.clear();
        _bayarController.clear();
      });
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

class _CartItemCard extends StatelessWidget {
  final _CartItem item;
  final VoidCallback onDelete;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final String Function(double) formatRp;

  const _CartItemCard({
    required this.item,
    required this.onDelete,
    required this.onIncrement,
    required this.onDecrement,
    required this.formatRp,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.xs),
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderLight),
      ),
      child: Row(
        children: [
          // Icon
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppTheme.primary.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(11),
            ),
            child: const Icon(
              Icons.medication_rounded,
              color: AppTheme.primary,
              size: 18,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.obat.nama,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  formatRp(item.obat.hargaJual),
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          // Qty controls
          Row(
            children: [
              _QtyButton(
                icon: Icons.remove_rounded,
                onTap: onDecrement,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  '${item.jumlah}',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textPrimary,
                  ),
                ),
              ),
              _QtyButton(
                icon: Icons.add_rounded,
                onTap: onIncrement,
                isPrimary: true,
              ),
            ],
          ),
          const SizedBox(width: 8),
          // Subtotal
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                formatRp(item.subtotal),
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary,
                ),
              ),
              GestureDetector(
                onTap: onDelete,
                child: const Padding(
                  padding: EdgeInsets.only(top: 4),
                  child: Icon(
                    Icons.delete_outline_rounded,
                    size: 16,
                    color: AppTheme.danger,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QtyButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool isPrimary;

  const _QtyButton({
    required this.icon,
    required this.onTap,
    this.isPrimary = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: isPrimary ? AppTheme.primary : AppTheme.surfaceVariant,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          size: 14,
          color: isPrimary ? Colors.white : AppTheme.textSecondary,
        ),
      ),
    );
  }
}
