import 'package:flutter/material.dart';

import '../widgets/product_quantity_card.dart';

class ProductQuantityScreen extends StatelessWidget {
  const ProductQuantityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('NovaShop')),
      body: const SafeArea(
        child: Center(
          child: SingleChildScrollView(child: ProductQuantityCard()),
        ),
      ),
    );
  }
}
