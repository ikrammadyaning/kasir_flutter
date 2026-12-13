import 'package:flutter/foundation.dart';

import '../pages/catalog.dart';

class CartProvider extends ChangeNotifier {
  final Map<Product, int> _items = {};

  Map<Product, int> get items => Map.unmodifiable(_items);
  int get itemCount => _items.values.fold(0, (sum, count) => sum + count);
  int get totalPrice => _items.entries.fold(
    0,
    (sum, entry) => sum + entry.key.price * entry.value,
  );

  void addToCart(Product product) {
    _items.update(product, (count) => count + 1, ifAbsent: () => 1);
    notifyListeners();
  }

  void remove(Product product) {
    final count = _items[product];
    if (count == null) return;
    if (count <= 1) {
      _items.remove(product);
    } else {
      _items[product] = count - 1;
    }
    notifyListeners();
  }
}
