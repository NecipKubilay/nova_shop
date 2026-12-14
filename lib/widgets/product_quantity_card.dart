import 'package:flutter/material.dart';

import '../core/routes/app_routes.dart';
import '../models/product.dart';
import '../state/cart.dart';

class ProductQuantityCard extends StatefulWidget {
  const ProductQuantityCard({
    super.key,
    this.product = sampleProduct,
    this.expanded = false,
  });

  final Product product;
  final bool expanded;

  @override
  State<ProductQuantityCard> createState() => _ProductQuantityCardState();
}

class _ProductQuantityCardState extends State<ProductQuantityCard> {
  int get _stock => widget.product.stock;
  int _quantity = 1;

  void _addToCart() {
    final scope = context.getInheritedWidgetOfExactType<CartScope>();
    final added = scope?.change(widget.product, _quantity) ?? true;
    final total = widget.product.priceFor(_quantity);
    ScaffoldMessenger.of(context)
      ..removeCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            added
                ? 'Örnek sepet: $_quantity adet ${widget.product.name.toLowerCase()} · $total'
                : 'Stok sınırı aşıldı. Sepette ${scope!.cart.quantityOf(widget.product)} adet var.',
          ),
        ),
      );
  }

  void _changeQuantity(int delta) {
    setState(() {
      _quantity += delta;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 480),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.expanded && widget.product.imagePath != null)
              SquareProductImage(product: widget.product),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (widget.expanded && widget.product.imagePath == null) ...[
                    ProductImage(product: widget.product, size: 128),
                    const SizedBox(height: 16),
                  ],
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      widget.product.category,
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: colors.primary,
                      ),
                    ),
                  ),
                  ListTile(
                    leading: widget.expanded
                        ? null
                        : CircleAvatar(
                            backgroundColor: colors.primaryContainer,
                            child: ProductImage(
                              product: widget.product,
                              size: 26,
                            ),
                          ),
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      widget.product.name,
                      style: theme.textTheme.headlineSmall,
                    ),
                    subtitle: widget.expanded
                        ? Text(widget.product.description)
                        : null,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          widget.product.priceFor(1),
                          style: theme.textTheme.titleLarge,
                        ),
                      ),
                      const Icon(Icons.inventory_2_outlined, size: 18),
                      const SizedBox(width: 6),
                      Flexible(child: Text('Stok: $_stock')),
                    ],
                  ),
                  const Divider(height: 18),
                  if (_stock == 0)
                    const Text('Stokta yok')
                  else ...[
                    Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 16,
                      children: [
                        IconButton.outlined(
                          tooltip: 'Adedi azalt',
                          onPressed: _quantity > 1
                              ? () => _changeQuantity(-1)
                              : null,
                          icon: const Icon(Icons.remove),
                        ),
                        Text(
                          '$_quantity adet',
                          style: theme.textTheme.titleMedium,
                        ),
                        IconButton.filled(
                          tooltip: 'Adedi artır',
                          onPressed: _quantity < _stock
                              ? () => _changeQuantity(1)
                              : null,
                          icon: const Icon(Icons.add),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Toplam: ${widget.product.priceFor(_quantity)}',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: _addToCart,
                      icon: const Icon(Icons.add_shopping_cart),
                      label: const Text('Sepete ekle'),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SquareProductImage extends StatelessWidget {
  const SquareProductImage({super.key, required this.product});
  final Product product;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, bounds) {
        final width = bounds.maxWidth;
        return SizedBox.square(
          dimension: width,
          child: Center(
            child: ProductImage(
              product: product,
              size: product.imagePath == null ? width * 0.62 : width,
            ),
          ),
        );
      },
    );
  }
}

class ProductImage extends StatelessWidget {
  const ProductImage({super.key, required this.product, required this.size});
  final Product product;
  final double size;

  @override
  Widget build(BuildContext context) {
    final path = product.imagePath;
    final placeholder = Icon(
      product.id == sampleProduct.id
          ? Icons.headphones
          : product.id == 'demo-keyboard'
          ? Icons.keyboard
          : Icons.inventory_2_outlined,
      size: size,
    );
    if (path == null) return placeholder;
    return Image.asset(
      path,
      cacheWidth: (size * MediaQuery.devicePixelRatioOf(context)).ceil().clamp(
        1,
        1024,
      ),
      width: size,
      height: size,
      fit: BoxFit.contain,
      errorBuilder: (_, _, _) => placeholder,
    );
  }
}
