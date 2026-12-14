import 'package:flutter/material.dart';

import 'core/routes/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'models/product.dart';
import 'screens/cart_screen.dart';
import 'screens/catalog_screen.dart';
import 'screens/home_screen.dart';
import 'screens/product_detail_screen.dart';
import 'services/product_service.dart';
import 'state/cart.dart';

class NovaShopApp extends StatefulWidget {
  const NovaShopApp({super.key, this.service = const ProductService()});
  final ProductService service;

  @override
  State<NovaShopApp> createState() => _NovaShopAppState();
}

class _NovaShopAppState extends State<NovaShopApp> {
  final _cart = Cart();

  bool _change(Product product, int delta) {
    var changed = false;
    setState(() => changed = _cart.change(product, delta));
    return changed;
  }

  @override
  Widget build(BuildContext context) {
    return CartScope(
      cart: _cart,
      change: _change,
      child: MaterialApp(
        title: 'NovaShop',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: ThemeMode.system,
        home: HomeScreen(service: widget.service),
        routes: {
          AppRoutes.catalog: (context) {
            final filter = ModalRoute.of(context)?.settings.arguments;
            return CatalogScreen(
              service: widget.service,
              filter: filter is CatalogFilter ? filter : const CatalogFilter(),
            );
          },
          AppRoutes.cart: (_) => const CartScreen(),
        },
        onGenerateRoute: (settings) {
          if (settings.name != AppRoutes.detail) return null;
          final product = settings.arguments;
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) {
              if (product is Product &&
                  product.stock >= 0 &&
                  product.unitPriceMinor >= 0 &&
                  product.name.trim().isNotEmpty) {
                return ProductDetailScreen(product: product);
              }
              return Scaffold(
                appBar: AppBar(title: const Text('Ürün detayı')),
                body: const Center(child: Text('Ürün bilgisi geçersiz.')),
              );
            },
          );
        },
      ),
    );
  }
}
