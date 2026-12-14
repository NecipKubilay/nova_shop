import 'package:flutter/widgets.dart';

import '../models/product.dart';

typedef CartLine = ({Product product, int quantity});

class Cart {
  final Map<String, CartLine> _lines = {};
  Iterable<CartLine> get lines => _lines.values;
  int get count => lines.fold(0, (sum, line) => sum + line.quantity);
  int quantityOf(Product product) => _lines[product.id]?.quantity ?? 0;

  bool change(Product product, int delta) {
    final quantity = quantityOf(product) + delta;
    if (quantity < 0 || quantity > product.stock || delta == 0) return false;
    if (quantity == 0) {
      _lines.remove(product.id);
    } else {
      _lines[product.id] = (product: product, quantity: quantity);
    }
    return true;
  }

  Map<String, int> get totals {
    final sums = <String, int>{};
    for (final line in lines) {
      final p = line.product;
      sums[p.currency] =
          (sums[p.currency] ?? 0) + p.unitPriceMinor * line.quantity;
    }
    return sums;
  }
}

class CartScope extends InheritedWidget {
  const CartScope({
    super.key,
    required this.cart,
    required this.change,
    required super.child,
  });
  final Cart cart;
  final bool Function(Product, int) change;
  static CartScope? of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<CartScope>();
  @override
  bool updateShouldNotify(CartScope oldWidget) => true;
}
