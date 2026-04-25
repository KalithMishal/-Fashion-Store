import 'package:flutter/foundation.dart';

import '../models/product.dart';

class CartLine {
  CartLine({required this.product, required this.quantity});

  final Product product;
  final int quantity;

  CartLine copyWith({int? quantity}) =>
      CartLine(product: product, quantity: quantity ?? this.quantity);

  double get lineTotal => product.price * quantity;
}

class CartController extends ChangeNotifier {
  final List<CartLine> _lines = [];

  List<CartLine> get lines => List.unmodifiable(_lines);

  double get subtotal =>
      _lines.fold<double>(0, (sum, line) => sum + line.lineTotal);

  void add(Product product, {int quantity = 1}) {
    final idx = _lines.indexWhere((l) => l.product.id == product.id);
    if (idx >= 0) {
      _lines[idx] = _lines[idx].copyWith(quantity: _lines[idx].quantity + 1);
    } else {
      _lines.add(CartLine(product: product, quantity: quantity));
    }
    notifyListeners();
  }

  void setQuantity(Product product, int quantity) {
    final idx = _lines.indexWhere((l) => l.product.id == product.id);
    if (idx < 0) return;
    if (quantity <= 0) {
      _lines.removeAt(idx);
    } else {
      _lines[idx] = _lines[idx].copyWith(quantity: quantity);
    }
    notifyListeners();
  }

  void remove(Product product) {
    _lines.removeWhere((l) => l.product.id == product.id);
    notifyListeners();
  }

  void clear() {
    _lines.clear();
    notifyListeners();
  }
}

