import 'package:flutter/material.dart';

import '../core/routes/app_routes.dart';
import '../models/product.dart';
import '../services/product_service.dart';
import '../widgets/product_tile.dart';
import '../widgets/shop_navigation.dart';
import 'catalog_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.service});
  final ProductService service;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<Product>> _products = widget.service.loadProducts();
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _openCatalog({String query = '', String? category}) {
    FocusScope.of(context).unfocus();
    _search.clear();
    Navigator.pushNamed<void>(
      context,
      AppRoutes.catalog,
      arguments: CatalogFilter(query: query.trim(), category: category),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        leading: Icon(
          Icons.shopping_bag_rounded,
          color: theme.colorScheme.primary,
        ),
        titleSpacing: 0,
        title: Text('NovaShop', style: theme.textTheme.titleLarge),
        actions: [
          IconButton(
            tooltip: 'Sepeti görüntüle',
            onPressed: () => Navigator.pushNamed<void>(context, AppRoutes.cart),
            icon: const CartIcon(),
          ),
          const SizedBox(width: 8),
        ],
      ),
      bottomNavigationBar: MediaQuery.viewInsetsOf(context).bottom > 0
          ? null
          : const ShopNavigation(index: 0),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: ListView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 24),
              children: [
                TextField(
                  controller: _search,
                  textInputAction: TextInputAction.search,
                  onSubmitted: (value) => _openCatalog(query: value),
                  decoration: InputDecoration(
                    hintText: 'Ürün ara',
                    filled: true,
                    fillColor: theme.colorScheme.surface,
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: IconButton(
                      tooltip: 'Ara',
                      icon: const Icon(Icons.arrow_forward_rounded),
                      onPressed: () => _openCatalog(query: _search.text),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: GestureDetector(
                    onTap: () => _openCatalog(),
                    child: AspectRatio(
                      aspectRatio: 2118 / 474,
                      child: Image.asset(
                        'assets/images/banners/banner.png',
                        semanticLabel: 'Kataloğu keşfet',
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) =>
                            const Center(child: Text('Kataloğu keşfet')),
                      ),
                    ),
                  ),
                ),
                FutureBuilder<List<Product>>(
                  future: _products,
                  builder: (context, snapshot) {
                    if (snapshot.hasError) {
                      return TextButton(
                        onPressed: () {
                          setState(() {
                            _products = widget.service.loadProducts();
                          });
                        },
                        child: const Text('Ürünler yüklenemedi. Tekrar dene'),
                      );
                    }
                    if (!snapshot.hasData)
                      return const Center(child: LinearProgressIndicator());
                    final products = snapshot.requireData;
                    if (products.isEmpty) return const Text('Henüz ürün yok.');
                    final categories = products.map((p) => p.category).toSet();
                    final picks = <String, Product>{};
                    for (final p in products) {
                      if (p.imagePath != null)
                        picks.putIfAbsent(p.category, () => p);
                    }
                    final photos = picks.values.toList();
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),
                        Text('Kategoriler', style: theme.textTheme.titleMedium),
                        const SizedBox(height: 10),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              for (final category in categories)
                                Padding(
                                  padding: const EdgeInsets.only(right: 10),
                                  child: ActionChip(
                                    avatar: Icon(
                                      _categoryIcon(category),
                                      size: 18,
                                    ),
                                    label: Text(category),
                                    onPressed: () =>
                                        _openCatalog(category: category),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                'Öne çıkanlar',
                                style: theme.textTheme.titleMedium,
                              ),
                            ),
                            TextButton(
                              onPressed: () => _openCatalog(),
                              child: const Text('Tümünü gör'),
                            ),
                          ],
                        ),
                        if (photos.isEmpty)
                          const Text('Fotoğraflı ürün bulunamadı.')
                        else
                          _ProductGrid(products: photos.take(2).toList()),
                        if (photos.length > 2) ...[
                          const SizedBox(height: 22),
                          Text(
                            'Senin için',
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 12),
                          _ProductGrid(products: photos.skip(2).toList()),
                        ],
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  IconData _categoryIcon(String category) => switch (category) {
    'Telefon' => Icons.smartphone,
    'Bilgisayar' => Icons.laptop_mac,
    'Saat' => Icons.watch_outlined,
    'Tablet' => Icons.tablet_mac,
    'Ses ve müzik' => Icons.headphones,
    'Gözlük' => Icons.view_in_ar,
    _ => Icons.category_outlined,
  };
}

class _ProductGrid extends StatelessWidget {
  const _ProductGrid({required this.products});
  final List<Product> products;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, bounds) {
        const gap = 12.0;
        final width = (bounds.maxWidth - gap) / 2;
        return GridView.builder(
          shrinkWrap: true,
          primary: false,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisExtent: ProductTile.gridHeight(context, width),
            crossAxisSpacing: gap,
            mainAxisSpacing: gap,
          ),
          itemCount: products.length,
          itemBuilder: (_, index) =>
              ProductTile(product: products[index], grid: true),
        );
      },
    );
  }
}
