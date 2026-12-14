import 'package:flutter_test/flutter_test.dart';
import 'package:nova_shop/core/routes/app_routes.dart';
import 'package:nova_shop/models/product.dart';
import 'package:nova_shop/state/cart.dart';

void main() {
  test(
    'Cart enforces stock across repeated additions and separates currencies',
    () {
      final cart = Cart();
      final phone = Product.fromJson({
        ...sampleProduct.toJson(),
        'id': 'phone',
        'currency': 'USD',
        'unitPriceMinor': 99900,
      });
      expect(cart.change(sampleProduct, 2), isTrue);
      expect(cart.change(sampleProduct, 2), isFalse);
      expect(cart.change(sampleProduct, 1), isTrue);
      expect(cart.change(phone, 2), isTrue);
      expect(cart.count, 5);
      expect(cart.lines.length, 2);
      expect(cart.totals, {'TRY': 38970, 'USD': 199800});
      expect(cart.change(phone, -3), isFalse);
      cart.change(phone, -2);
      expect(cart.totals, {'TRY': 38970});
      cart.change(sampleProduct, -3);
      expect(cart.lines, isEmpty);
      expect(cart.totals, isEmpty);
    },
  );
}
