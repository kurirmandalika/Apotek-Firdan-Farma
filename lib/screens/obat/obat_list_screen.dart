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
      final path = await _spreadsheetService.connectSpreadsheet();
      if (path == null) return;
      messenger.showSnackBar(
        const SnackBar(content: Text('Mengimpor data dari file perangkat...')),
      );
      final count = await provider.importFromSpreadsheet();
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(content: Text('Berhasil mengimpor $count data obat dari perangkat!')),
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
      appBar: AppBar(
        title: const Text(AppConstants.obatTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.file_open),
            tooltip: 'Import Excel dari Perangkat',
            onPressed: _importFromDevice,
          ),
        ],
      ),
      body: Consumer<ObatProvider>(
        builder: (context, provider, _) {
          if (provider.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.error != null) {
            return Center(child: Text(provider.error!));
          }
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: TextField(
                  controller: _searchController,
                  decoration: const InputDecoration(
                    labelText: AppConstants.searchObatHint,
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) async {
                    await provider.load(keyword: value.isEmpty ? null : value);
                  },
                ),
              ),
              if (provider.items.isEmpty)
                const Expanded(
                  child: Center(child: Text(AppConstants.noObatData)),
                )
              else
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    itemCount: provider.items.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final obat = provider.items[index];
                      final lowStock = obat.stokTersedia <= obat.stokMinimal;
                      return Card(
                        child: ListTile(
                          title: Text(obat.nama),
                          subtitle: Text(
                            '${obat.kodeObat} • Stok: ${obat.stokTersedia}',
                          ),
                          trailing: Text(
                            'Rp ${obat.hargaJual.toStringAsFixed(0)}',
                            style: TextStyle(
                              color: lowStock ? AppTheme.danger : null,
                            ),
                          ),
                          onTap: () => _showDetail(obat),
                        ),
                      );
                    },
                  ),
                ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showForm(null),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showDetail(Obat obat) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(obat.nama),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Kode: ${obat.kodeObat}'),
            Text('Kategori: ${obat.kategoriNama ?? '-'}'),
            Text('Harga Beli: Rp ${obat.hargaBeli.toStringAsFixed(0)}'),
            Text('Harga Jual: Rp ${obat.hargaJual.toStringAsFixed(0)}'),
            Text('Stok: ${obat.stokTersedia} (ubah lewat menu Stok)'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () async {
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
                      child: const Text('Batal'),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.danger,
                      ),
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
                      const SnackBar(content: Text('Obat berhasil dihapus & Excel disinkronkan!')),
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
            },
            style: TextButton.styleFrom(foregroundColor: AppTheme.danger),
            child: const Text('Hapus'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(AppConstants.closeButton),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _showForm(obat);
            },
            child: const Text(AppConstants.editButton),
          ),
        ],
      ),
    );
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
      text: (obat?.stokMinimal ?? 5).toString(),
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
              children: [
                TextField(
                  controller: namaController,
                  decoration: const InputDecoration(labelText: 'Nama obat'),
                ),
                TextField(
                  controller: kodeController,
                  decoration: const InputDecoration(labelText: 'Kode obat'),
                ),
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
                  decoration: const InputDecoration(labelText: 'Kategori'),
                ),
                TextField(
                  controller: hargaBeliController,
                  decoration: const InputDecoration(labelText: 'Harga beli'),
                  keyboardType: TextInputType.number,
                ),
                TextField(
                  controller: hargaJualController,
                  decoration: const InputDecoration(labelText: 'Harga jual'),
                  keyboardType: TextInputType.number,
                ),
                TextField(
                  controller: stokMinimalController,
                  decoration: const InputDecoration(
                    labelText: 'Stok minimal (ambang batas warning)',
                  ),
                  keyboardType: TextInputType.number,
                ),
                if (obat == null)
                  const Padding(
                    padding: EdgeInsets.only(top: 8),
                    child: Text(
                      'Stok awal diinput lewat menu Stok setelah obat ini disimpan.',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ),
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
                  stokMinimal: int.tryParse(stokMinimalController.text) ?? 5,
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
