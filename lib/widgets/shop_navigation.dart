import 'package:flutter/material.dart';

import '../core/routes/app_routes.dart';
import '../state/cart.dart';

class CartIcon extends StatelessWidget {
  const CartIcon({super.key});

  @override
  Widget build(BuildContext context) {
    final count = CartScope.of(context)?.cart.count ?? 0;
    return Badge.count(
      count: count,
      isLabelVisible: count > 0,
      child: const Icon(Icons.shopping_bag_outlined),
    );
  }
}

class ShopNavigation extends StatelessWidget {
  const ShopNavigation({super.key, required this.index});
  final int index;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: index,
      height: 68,
      onDestinationSelected: (target) {
        if (target == index) return;
        final nav = Navigator.of(context);
        if (target == 0) {
          nav.popUntil((route) => route.isFirst);
        } else if (target == 1) {
          var found = false;
          nav.popUntil((route) {
            found = route.settings.name == AppRoutes.catalog;
            return found || route.isFirst;
          });
          if (!found) nav.pushNamed<void>(AppRoutes.catalog);
        } else {
          nav.pushNamed<void>(AppRoutes.cart);
        }
      },
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home),
          label: 'Ana sayfa',
        ),
        NavigationDestination(
          icon: Icon(Icons.grid_view_outlined),
          selectedIcon: Icon(Icons.grid_view),
          label: 'Katalog',
        ),
        NavigationDestination(icon: CartIcon(), label: 'Sepet'),
      ],
    );
  }
}
