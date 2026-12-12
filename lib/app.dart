import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'screens/product_quantity_screen.dart';

class NovaShopApp extends StatelessWidget {
  const NovaShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NovaShop',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: const ProductQuantityScreen(),
    );
  }
}
