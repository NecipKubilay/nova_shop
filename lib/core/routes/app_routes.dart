import '../../models/product.dart';

abstract final class AppRoutes {
  static const catalog = '/catalog';
  static const detail = '/product';
  static const cart = '/cart';
}

const sampleProduct = Product(
  id: 'demo-headphones',
  name: 'Kulaklık',
  category: 'Ses ve müzik',
  description: 'Günlük kullanım için yumuşak kulak yastıklı kablosuz kulaklık.',
  unitPriceMinor: 12990,
  stock: 3,
);
