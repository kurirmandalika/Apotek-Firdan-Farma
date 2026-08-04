import 'package:flutter/material.dart';
import '../../services/pin_service.dart';
import '../../utils/app_constants.dart';
import '../../utils/theme.dart';

class PinScreen extends StatefulWidget {
  final bool requireSetup;
  const PinScreen({super.key, this.requireSetup = false});

  @override
  State<PinScreen> createState() => _PinScreenState();
}

class _PinScreenState extends State<PinScreen> {
  final _pinService = PinService();
  final _controller = TextEditingController();
  String _status = AppConstants.pinStatusPrompt;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.requireSetup
              ? AppConstants.pinSetupTitle
              : AppConstants.pinVerifyTitle,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _status,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: AppSpacing.md),
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              obscureText: true,
              maxLength: AppConstants.pinLength,
              decoration: const InputDecoration(
                labelText: AppConstants.pinLabel,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            ElevatedButton(
              onPressed: _submit,
              child: Text(
                widget.requireSetup
                    ? AppConstants.savePinButton
                    : AppConstants.verifyPinButton,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _submit() async {
    final pin = _controller.text;
    if (widget.requireSetup) {
      await _pinService.setPin(pin);
      if (!mounted) return;
      Navigator.pop(context);
      return;
    }

    final valid = await _pinService.verifyPin(pin);
    if (!mounted) return;
    if (valid) {
      Navigator.pop(context, true);
    } else {
      setState(() => _status = AppConstants.pinWrongMessage);
    }
  }
}
