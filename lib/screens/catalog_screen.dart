import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/product_service.dart';
import '../widgets/product_tile.dart';
import '../widgets/shop_navigation.dart';

class CatalogFilter {
  const CatalogFilter({this.query = '', this.category});
  final String query;
  final String? category;
}

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({
    super.key,
    this.service = const ProductService(),
    this.filter = const CatalogFilter(),
  });
  final CatalogFilter filter;
  final ProductService service;

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  late Future<List<Product>> _products = widget.service.loadProducts();
  late String _query = _normalize(widget.filter.query);
  late String? _category = widget.filter.category;
  bool _grid = true;

  String _normalize(String text) =>
      text.trim().replaceAll('İ', 'i').toLowerCase().replaceAll('ı', 'i');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: MediaQuery.viewInsetsOf(context).bottom > 0
          ? null
          : const ShopNavigation(index: 1),
      appBar: AppBar(
        title: const Text('Ürün kataloğu'),
        actions: [
          IconButton(
            tooltip: _grid ? 'Liste görünümü' : 'Izgara görünümü',
            icon: Icon(_grid ? Icons.view_list_outlined : Icons.grid_view),
            onPressed: () => setState(() => _grid = !_grid),
          ),
        ],
      ),
      body: SafeArea(
        child: FutureBuilder<List<Product>>(
          future: _products,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(
                child: TextButton(
                  onPressed: () {
                    final retry = widget.service.loadProducts();
                    setState(() {
                      _products = retry;
                    });
                  },
                  child: const Text('Ürünler yüklenemedi. Tekrar dene'),
                ),
              );
            }
            final products = snapshot.requireData;
            if (products.isEmpty) {
              return const Center(child: Text('Henüz ürün yok.'));
            }
            final categories = products.map((p) => p.category).toSet();
            final results = products
                .where(
                  (p) =>
                      (_category == null || _category == p.category) &&
                      _normalize(p.name).contains(_query),
                )
                .toList();
            return LayoutBuilder(
              builder: (context, bounds) {
                const gap = 12.0;
                final columns = (bounds.maxWidth ~/ 180).clamp(2, 5);
                final tileWidth =
                    (bounds.maxWidth - gap * (columns + 1)) / columns;
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: TextFormField(
                        initialValue: widget.filter.query,
                        decoration: const InputDecoration(
                          labelText: 'Ürün ara',
                          prefixIcon: Icon(Icons.search),
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (value) =>
                            setState(() => _query = _normalize(value)),
                      ),
                    ),
                    if (bounds.maxHeight >= 180)
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        child: Row(
                          children: [
                            for (final category in <String?>[
                              null,
                              ...categories,
                            ])
                              Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: ChoiceChip(
                                  label: Text(category ?? 'Tümü'),
                                  selected: category == _category,
                                  onSelected: (_) =>
                                      setState(() => _category = category),
                                ),
                              ),
                          ],
                        ),
                      ),
                    Expanded(
                      child: results.isEmpty
                          ? const Center(child: Text('Ürün bulunamadı.'))
                          : _grid
                          ? GridView.builder(
                              padding: const EdgeInsets.fromLTRB(
                                gap,
                                0,
                                gap,
                                16,
                              ),
                              keyboardDismissBehavior:
                                  ScrollViewKeyboardDismissBehavior.onDrag,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: columns,
                                    mainAxisExtent: ProductTile.gridHeight(
                                      context,
                                      tileWidth,
                                    ),
                                    mainAxisSpacing: gap,
                                    crossAxisSpacing: gap,
                                  ),
                              itemCount: results.length,
                              itemBuilder: (_, i) =>
                                  ProductTile(product: results[i], grid: true),
                            )
                          : ListView.builder(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              keyboardDismissBehavior:
                                  ScrollViewKeyboardDismissBehavior.onDrag,
                              itemCount: results.length,
                              itemBuilder: (_, i) =>
                                  ProductTile(product: results[i], grid: false),
                            ),
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}
