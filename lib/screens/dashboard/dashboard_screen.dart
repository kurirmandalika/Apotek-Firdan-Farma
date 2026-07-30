import 'package:flutter/material.dart';
import '../../utils/theme.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Ringkasan Apotek', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: const [
                Expanded(child: _SummaryCard(title: 'Total Obat', value: '3')),
                SizedBox(width: 12),
                Expanded(child: _SummaryCard(title: 'Transaksi Hari Ini', value: '0')),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            const _SummaryCard(title: 'Stok Menipis', value: '0 obat'),
          ],
        ),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String title;
  final String value;

  const _SummaryCard({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(color: AppTheme.textSecondary)),
            const SizedBox(height: 8),
            Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
