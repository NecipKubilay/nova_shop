import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nova_shop/services/product_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const service = ProductService();
  test('All imported products have bundled images and USD prices', () async {
    final imported = (await service.loadProducts()).where(
      (p) => p.id.startsWith('want-'),
    );
    expect(imported, hasLength(20));
    expect(imported.first.priceFor(2), '1998,00 USD');
    for (final product in imported) {
      expect(product.currency, 'USD');
      expect(
        (await rootBundle.load(product.imagePath!)).lengthInBytes,
        greaterThan(0),
      );
    }
    expect(
      (await rootBundle.load('assets/images/banners/banner.png')).lengthInBytes,
      greaterThan(0),
    );
  });
  test('Bundled catalog loads and rejects duplicate identifiers', () async {
    final products = await service.loadProducts();
    expect(products, isNotEmpty);
    final item = products.first.toJson();
    expect(
      () => service.parseProducts(jsonEncode([item, item])),
      throwsFormatException,
    );
  });
  test('Empty and malformed lists are distinct', () {
    expect(service.parseProducts('[]'), isEmpty);
    for (final input in ['{', '{}', '[null]', '[{}]']) {
      expect(() => service.parseProducts(input), throwsFormatException);
    }
  });
}
