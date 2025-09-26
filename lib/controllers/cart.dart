import 'package:flutter/material.dart';

class CartController extends ChangeNotifier {
  // key: itemId, value: map with fields (id, name, image, price, qty)
  final Map<String, Map<String, dynamic>> _cart = {};

  Map<String, Map<String, dynamic>> get cart => _cart;

  void addItem(Map<String, dynamic> item) {
    final id = item['id'] ?? item['docId'] ?? item['name'];
    if (_cart.containsKey(id)) {
      _cart[id]!['qty'] = (_cart[id]!['qty'] as int) + 1;
    } else {
      _cart[id] = {
        'id': id,
        'name': item['name'],
        'image': item['image'],
        'price': (item['price'] is int) ? (item['price'] as int).toDouble() : (item['price'] ?? 0.0),
        'qty': 1,
      };
    }
    notifyListeners();
  }

  void increase(String id) {
    if (_cart.containsKey(id)) {
      _cart[id]!['qty'] = (_cart[id]!['qty'] as int) + 1;
      notifyListeners();
    }
  }

  void decrease(String id) {
    if (!_cart.containsKey(id)) return;
    final qty = _cart[id]!['qty'] as int;
    if (qty > 1) {
      _cart[id]!['qty'] = qty - 1;
    } else {
      _cart.remove(id);
    }
    notifyListeners();
  }

  void remove(String id) {
    _cart.remove(id);
    notifyListeners();
  }

  double get total {
    double sum = 0;
    for (final item in _cart.values) {
      final p = item['price'] as double;
      final q = item['qty'] as int;
      sum += p * q;
    }
    return sum;
  }

  List<Map<String, dynamic>> get items => _cart.values.map((e) => e).toList();

  void clear() {
    _cart.clear();
    notifyListeners();
  }
}
