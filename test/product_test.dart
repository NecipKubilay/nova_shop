import 'package:flutter_test/flutter_test.dart';
import 'package:nova_shop/core/routes/app_routes.dart';
import 'package:nova_shop/models/product.dart';

void main() {
  test('Product preserves its fields and formats kuruş', () {
    final data = {
      ...sampleProduct.toJson(),
      'imagePath': 'assets/images/products/test.png',
    };
    final product = Product.fromJson(data);
    expect(product.toJson(), data);
    expect(product.priceFor(3), '389,70 TL');
  });

  test('Invalid prices, stock and names are rejected', () {
    for (final field in [
      {'stock': -1},
      {'unitPriceMinor': 1.5},
      {'name': ' '},
    ]) {
      expect(
        () => Product.fromJson({...sampleProduct.toJson(), ...field}),
        throwsFormatException,
      );
    }
  });
}
