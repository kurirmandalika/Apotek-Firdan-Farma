import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/obat_provider.dart';
import '../../utils/theme.dart';
import '../../models/obat.dart';

class ObatListScreen extends StatefulWidget {
  const ObatListScreen({super.key});

  @override
  State<ObatListScreen> createState() => _ObatListScreenState();
}

class _ObatListScreenState extends State<ObatListScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<ObatProvider>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Data Obat')),
      body: Consumer<ObatProvider>(
        builder: (context, provider, _) {
          if (provider.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.error != null) {
            return Center(child: Text(provider.error!));
          }
          if (provider.items.isEmpty) {
            return const Center(child: Text('Belum ada data obat'));
          }
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: TextField(
                  controller: _searchController,
                  decoration: const InputDecoration(
                    labelText: 'Cari obat',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) async {
                    await provider.load(keyword: value);
                  },
                ),
              ),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  itemCount: provider.items.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final obat = provider.items[index];
                    return Card(
                      child: ListTile(
                        title: Text(obat.nama),
                        subtitle: Text(
                          '${obat.kodeObat} • Stok: ${obat.stokTersedia}',
                        ),
                        trailing: Text(
                          'Rp ${obat.hargaJual.toStringAsFixed(0)}',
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
            Text('Harga Jual: Rp ${obat.hargaJual.toStringAsFixed(0)}'),
            Text('Stok: ${obat.stokTersedia}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _showForm(obat);
            },
            child: const Text('Edit'),
          ),
        ],
      ),
    );
  }

  void _showForm(Obat? obat) {
    final namaController = TextEditingController(text: obat?.nama ?? '');
    final kodeController = TextEditingController(text: obat?.kodeObat ?? '');
    final hargaJualController = TextEditingController(
      text: obat?.hargaJual.toString() ?? '',
    );
    final stokController = TextEditingController(
      text: obat?.stokTersedia.toString() ?? '',
    );

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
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
              TextField(
                controller: hargaJualController,
                decoration: const InputDecoration(labelText: 'Harga jual'),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: stokController,
                decoration: const InputDecoration(labelText: 'Stok tersedia'),
                keyboardType: TextInputType.number,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () async {
              final provider = context.read<ObatProvider>();
              final data = Obat(
                id: obat?.id,
                nama: namaController.text,
                kodeObat: kodeController.text,
                kategoriId: 1,
                hargaBeli: 0,
                hargaJual: double.tryParse(hargaJualController.text) ?? 0,
                stokTersedia: int.tryParse(stokController.text) ?? 0,
              );
              if (obat == null) {
                await provider.create(data);
              } else {
                await provider.update(data);
              }
              if (mounted) Navigator.pop(context);
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }
}
