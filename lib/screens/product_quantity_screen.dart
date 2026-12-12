import 'package:flutter/material.dart';

class ProductQuantityScreen extends StatefulWidget {
  const ProductQuantityScreen({super.key});

  @override
  State<ProductQuantityScreen> createState() => _ProductQuantityScreenState();
}

class _ProductQuantityScreenState extends State<ProductQuantityScreen> {
  static const _stock = 3;
  static const _unitPriceInKurus = 12990;
  int _quantity = 1;

  String _formatPrice(int kurus) {
    final fraction = (kurus % 100).toString().padLeft(2, '0');
    return '${kurus ~/ 100},$fraction TL';
  }

  void _showCartPreview() {
    final total = _formatPrice(_unitPriceInKurus * _quantity);
    ScaffoldMessenger.of(context)
      ..removeCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Örnek sepet: $_quantity adet kulaklık · $total'),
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
    return Scaffold(
      appBar: AppBar(title: const Text('NovaShop')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 24),
                        decoration: BoxDecoration(
                          color: colors.primaryContainer,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(
                          Icons.headphones,
                          size: 80,
                          color: colors.onPrimaryContainer,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Ses ve müzik',
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: colors.primary,
                          ),
                        ),
                      ),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          'Kulaklık',
                          style: theme.textTheme.headlineSmall,
                        ),
                        subtitle: const Text(
                          'Günlük kullanım için yumuşak kulak yastıklı kablosuz kulaklık.',
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              _formatPrice(_unitPriceInKurus),
                              style: theme.textTheme.titleLarge,
                            ),
                          ),
                          const Icon(Icons.inventory_2_outlined, size: 18),
                          const SizedBox(width: 6),
                          const Flexible(child: Text('Stok: $_stock')),
                        ],
                      ),
                      const Divider(height: 32),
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
                        'Toplam: ${_formatPrice(_unitPriceInKurus * _quantity)}',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 12),
                      FilledButton.icon(
                        onPressed: _showCartPreview,
                        icon: const Icon(Icons.add_shopping_cart),
                        label: const Text('Sepete ekle'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
