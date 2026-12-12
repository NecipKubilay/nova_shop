import 'package:flutter/material.dart';

class NovaShopApp extends StatelessWidget {
  const NovaShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NovaShop',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text('NovaShop')),
        body: const Center(child: Text('Hello World')),
      ),
    );
  }
}
