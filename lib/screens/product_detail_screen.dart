import 'package:flutter/material.dart';

import '../core/routes/app_routes.dart';
import '../models/product.dart';
import '../widgets/product_quantity_card.dart';
import '../widgets/shop_navigation.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key, this.product = sampleProduct});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ürün detayı'),
        actions: [
          IconButton(
            tooltip: 'Sepeti görüntüle',
            icon: const CartIcon(),
            onPressed: () => Navigator.pushNamed<void>(context, AppRoutes.cart),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: ProductQuantityCard(product: product, expanded: true),
          ),
        ),
      ),
    );
  }
}
