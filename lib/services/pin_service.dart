import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../utils/app_constants.dart';

class PinService {
  static const _storageKey = AppConstants.appPinStorageKey;
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<bool> hasPin() async {
    final pin = await _storage.read(key: _storageKey);
    return pin != null && pin.isNotEmpty;
  }

  Future<void> setPin(String pin) async {
    await _storage.write(key: _storageKey, value: pin);
  }

  Future<void> updatePin(String pin) async {
    await _storage.write(key: _storageKey, value: pin);
  }

  Future<bool> verifyPin(String pin) async {
    final savedPin = await _storage.read(key: _storageKey);
    return savedPin == pin;
  }

  Future<void> clearPin() async {
    await _storage.delete(key: _storageKey);
  }
}
