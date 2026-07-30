import 'package:flutter/foundation.dart';
import '../models/obat.dart';
import '../services/obat_service.dart';

class ObatProvider extends ChangeNotifier {
  final ObatService _service = ObatService();
  List<Obat> _items = [];
  bool _loading = false;
  String? _error;

  List<Obat> get items => _items;
  bool get loading => _loading;
  String? get error => _error;

  Future<void> load({String? keyword, int? kategoriId}) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _items = await _service.getAll(keyword: keyword, kategoriId: kategoriId);
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> create(Obat obat) async {
    await _service.insert(obat);
    await load();
  }

  Future<void> update(Obat obat) async {
    await _service.update(obat);
    await load();
  }

  Future<void> delete(int id) async {
    await _service.delete(id);
    await load();
  }
}
