import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import '../../data/repositories/menu_repository.dart';
import '../../domain/models/menu_item.dart';

class MenuViewModel extends ChangeNotifier {
  final MenuRepository _repository;

  late final List<MenuItem> _allItems;
  String _selectedCategory = 'Semua';
  MenuItem? _selectedItem;
  final Map<String, int> _cart = {};

  MenuViewModel(this._repository) {
    _allItems = List<MenuItem>.from(_repository.getMenuItems());
    if (_allItems.isNotEmpty) {
      _selectedItem = _allItems.first;
    }
  }

  List<String> get categories {
    final cats = _allItems.map((e) => e.kategori).toSet().toList();
    return ['Semua', ...cats];
  }

  String get selectedCategory => _selectedCategory;

  List<MenuItem> get filteredItems {
    if (_selectedCategory == 'Semua') return _allItems;
    return _allItems.where((item) => item.kategori == _selectedCategory).toList();
  }

  MenuItem? get selectedItem => _selectedItem;

  Map<MenuItem, int> get orderedItems {
    final result = <MenuItem, int>{};
    for (final entry in _cart.entries) {
      final item = _allItems.firstWhere((e) => e.id == entry.key);
      result[item] = entry.value;
    }
    return result;
  }

  int get totalItems => _cart.values.fold(0, (sum, qty) => sum + qty);

  int get totalHarga {
    int total = 0;
    for (final entry in orderedItems.entries) {
      total += entry.key.harga * entry.value;
    }
    return total;
  }

  String get totalHargaFormatted {
    final str = totalHarga.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < str.length; i++) {
      final posFromEnd = str.length - i;
      buffer.write(str[i]);
      if (posFromEnd > 1 && posFromEnd % 3 == 1) {
        buffer.write('.');
      }
    }
    return 'Rp $buffer';
  }

  void addMenuItem({
    required String nama,
    required String kategori,
    required int harga,
    required String deskripsi,
    Uint8List? imageBytes,
  }) {
    final newItem = MenuItem(
      id: 'm_${DateTime.now().millisecondsSinceEpoch}',
      nama: nama.trim(),
      kategori: kategori,
      harga: harga,
      deskripsi: deskripsi.trim().isEmpty
          ? 'Menu baru di NusaKantin.'
          : deskripsi.trim(),
      imageBytes: imageBytes,
    );
    _allItems.insert(0, newItem);
    _selectedItem = newItem;
    notifyListeners();
  }

  void selectCategory(String category) {
    _selectedCategory = category;
    final items = filteredItems;
    if (items.isNotEmpty && !items.contains(_selectedItem)) {
      _selectedItem = items.first;
    }
    notifyListeners();
  }

  void selectItem(MenuItem item) {
    _selectedItem = item;
    notifyListeners();
  }

  void addToOrder(MenuItem item) {
    _cart[item.id] = (_cart[item.id] ?? 0) + 1;
    notifyListeners();
  }

  void removeFromOrder(MenuItem item) {
    final current = _cart[item.id] ?? 0;
    if (current <= 1) {
      _cart.remove(item.id);
    } else {
      _cart[item.id] = current - 1;
    }
    notifyListeners();
  }

  void clearOrder() {
    _cart.clear();
    notifyListeners();
  }
}
