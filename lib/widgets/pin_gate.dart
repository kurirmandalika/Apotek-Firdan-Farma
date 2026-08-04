import 'package:flutter/material.dart';
import '../services/pin_service.dart';
import '../utils/theme.dart';

class PinGate extends StatefulWidget {
  final Widget child;
  const PinGate({super.key, required this.child});

  @override
  State<PinGate> createState() => _PinGateState();
}

class _PinGateState extends State<PinGate> {
  final _pinService = PinService();
  final _controller = TextEditingController();
  bool _unlocked = false;
  String? _error;

  Future<void> _verify() async {
    final valid = await _pinService.verifyPin(_controller.text);
    if (!mounted) return;
    if (valid) {
      setState(() => _unlocked = true);
    } else {
      setState(() => _error = 'PIN salah');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_unlocked) return widget.child;

    return Scaffold(
      appBar: AppBar(title: const Text('Verifikasi PIN')),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.lock_outline, size: 48, color: AppTheme.textSecondary),
            const SizedBox(height: AppSpacing.md),
            const Text('Halaman ini khusus owner, masukkan PIN'),
            const SizedBox(height: AppSpacing.md),
            TextField(
              controller: _controller,
              obscureText: true,
              keyboardType: TextInputType.number,
              maxLength: 6,
              decoration: InputDecoration(labelText: 'PIN', errorText: _error),
              onSubmitted: (_) => _verify(),
            ),
            ElevatedButton(onPressed: _verify, child: const Text('Buka')),
          ],
        ),
      ),
    );
  }
}