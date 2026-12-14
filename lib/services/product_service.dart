import 'dart:convert';

import 'package:flutter/services.dart';

import '../core/constants/asset_paths.dart';
import '../models/product.dart';

class ProductService {
  const ProductService();

  Future<List<Product>> loadProducts() async {
    final source = await rootBundle.loadString(AssetPaths.products);
    return parseProducts(source);
  }

  List<Product> parseProducts(String source) {
    final data = jsonDecode(source);
    if (data is! List) throw const FormatException('Ürün listesi bekleniyor.');
    final ids = <String>{};
    return data
        .map((item) {
          if (item is! Map<String, dynamic>) {
            throw const FormatException('Geçersiz ürün kaydı.');
          }
          final product = Product.fromJson(item);
          if (!ids.add(product.id)) {
            throw FormatException('Tekrarlanan ürün kodu: ${product.id}');
          }
          return product;
        })
        .toList(growable: false);
  }
}
