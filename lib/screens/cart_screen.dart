import 'package:flutter/material.dart';

import '../models/product.dart';
import '../state/cart.dart';
import '../widgets/product_quantity_card.dart';
import '../widgets/shop_navigation.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = CartScope.of(context);
    final cart = scope?.cart;
    final lines = cart?.lines.toList() ?? const <CartLine>[];
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Sepetim')),
      bottomNavigationBar: const ShopNavigation(index: 2),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (lines.isEmpty) ...[
              const SizedBox(height: 64),
              Icon(
                Icons.shopping_bag_outlined,
                size: 72,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(height: 16),
              Text(
                'Sepetin boş',
                style: theme.textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                'Beğendiğin ürünleri buraya ekleyebilirsin.',
                textAlign: TextAlign.center,
              ),
            ] else ...[
              Text('${cart!.count} ürün', style: theme.textTheme.titleMedium),
              for (final line in lines) _CartItem(line: line, scope: scope!),
              const Divider(height: 32),
              Text('Sepet toplamı', style: theme.textTheme.titleLarge),
              for (final total in cart.totals.entries)
                Text(
                  Product.formatPrice(total.value, total.key),
                  textAlign: TextAlign.end,
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: theme.colorScheme.primary,
                  ),
                ),
            ],
            if (Navigator.canPop(context)) ...[
              const SizedBox(height: 24),
              FilledButton.tonal(
                onPressed: () => Navigator.pop(context),
                child: const Text('Alışverişe devam et'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _CartItem extends StatelessWidget {
  const _CartItem({required this.line, required this.scope});
  final CartLine line;
  final CartScope scope;

  @override
  Widget build(BuildContext context) {
    final p = line.product;
    final n = line.quantity;
    void change(int delta) {
      ScaffoldMessenger.of(context).removeCurrentSnackBar();
      scope.change(p, delta);
    }

    return Card(
      margin: const EdgeInsets.only(top: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                ProductImage(product: p, size: 56),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    p.name,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                IconButton(
                  tooltip: 'Sepetten çıkar',
                  onPressed: () => change(-n),
                  icon: const Icon(Icons.delete_outline),
                ),
              ],
            ),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 12,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: 'Adedi azalt',
                      onPressed: n > 1 ? () => change(-1) : null,
                      icon: const Icon(Icons.remove),
                    ),
                    Text('$n adet'),
                    IconButton(
                      tooltip: 'Adedi artır',
                      onPressed: n < p.stock ? () => change(1) : null,
                      icon: const Icon(Icons.add),
                    ),
                  ],
                ),
                Text(
                  p.priceFor(n),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
