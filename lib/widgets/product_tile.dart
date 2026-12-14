import 'package:flutter/material.dart';

import '../core/routes/app_routes.dart';
import '../models/product.dart';
import 'product_quantity_card.dart';

class ProductTile extends StatelessWidget {
  const ProductTile({super.key, required this.product, required this.grid});
  final Product product;
  final bool grid;

  static double gridHeight(BuildContext context, double width) =>
      width + 28 + MediaQuery.textScalerOf(context).scale(64);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final price = product.stock == 0 ? 'Stokta yok' : product.priceFor(1);
    final info = ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 12),
      leading: grid ? null : ProductImage(product: product, size: 48),
      title: Text(
        product.name,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: theme.textTheme.titleSmall,
      ),
      subtitle: Text(
        grid ? price : '${product.category} · $price',
        style: theme.textTheme.labelLarge?.copyWith(
          color: theme.colorScheme.primary,
        ),
      ),
    );
    return Card(
      clipBehavior: Clip.antiAlias,
      margin: grid ? EdgeInsets.zero : const EdgeInsets.only(bottom: 10),
      child: InkWell(
        onTap: () => Navigator.pushNamed<void>(
          context,
          AppRoutes.detail,
          arguments: product,
        ),
        child: grid
            ? Column(
                children: [
                  SquareProductImage(product: product),
                  Expanded(child: Center(child: info)),
                ],
              )
            : info,
      ),
    );
  }
}
