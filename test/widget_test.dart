import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:flutter_test/flutter_test.dart';
import 'package:nova_shop/app.dart';
import 'package:nova_shop/services/product_service.dart';
import 'package:nova_shop/core/routes/app_routes.dart';
import 'package:nova_shop/models/product.dart';
import 'package:nova_shop/screens/cart_screen.dart';
import 'package:nova_shop/screens/catalog_screen.dart';
import 'package:nova_shop/screens/product_detail_screen.dart';
import 'package:nova_shop/widgets/product_quantity_card.dart';

class _MissingImages extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) async {
    if (key == 'AssetManifest.bin') {
      return const StandardMessageCodec().encodeMessage(<String, dynamic>{})!;
    }
    throw FlutterError('Missing $key');
  }
}

class _CatalogService extends ProductService {
  late List<Product> products;
  @override
  Future<List<Product>> loadProducts() async => products;
}

class _RetryService extends ProductService {
  int attempts = 0;

  @override
  Future<List<Product>> loadProducts() async {
    if (++attempts == 1) throw const FormatException('JSON');
    return [];
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final service = _CatalogService();
  testWidgets('Missing product image falls back to an icon', (tester) async {
    final product = Product.fromJson({
      ...sampleProduct.toJson(),
      'imagePath': 'assets/missing.jpg',
    });
    await tester.pumpWidget(
      MaterialApp(
        home: DefaultAssetBundle(
          bundle: _MissingImages(),
          child: ProductImage(product: product, size: 48),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.headphones), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
  setUpAll(() async {
    service.products = await const ProductService().loadProducts();
  });

  testWidgets('Catalog retries after invalid data and handles an empty list', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: CatalogScreen(service: _RetryService())),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ürünler yüklenemedi. Tekrar dene'));
    await tester.pumpAndSettle();
    expect(find.text('Henüz ürün yok.'), findsOneWidget);
  });

  testWidgets('Unavailable products cannot be added', (tester) async {
    final product = Product.fromJson({...sampleProduct.toJson(), 'stock': 0});
    await tester.pumpWidget(
      MaterialApp(home: ProductDetailScreen(product: product)),
    );
    expect(find.text('Stokta yok'), findsOneWidget);
    expect(find.text('Sepete ekle'), findsNothing);
  });

  testWidgets('Compact dark catalog remains searchable above the keyboard', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 480);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetViewInsets);
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData.dark(),
        home: CatalogScreen(service: service),
      ),
    );
    await tester.pumpAndSettle();
    tester.view.viewInsets = const FakeViewPadding(bottom: 320);
    await tester.enterText(find.byType(TextField), 'kulaklık');
    await tester.pumpAndSettle();
    expect(find.byType(GridView), findsOneWidget);
    expect(tester.takeException(), isNull);
    tester.view.resetViewInsets();
    await tester.pumpAndSettle();
    expect(find.widgetWithText(ListTile, 'Kulaklık'), findsOneWidget);
    expect(find.text('Klavye'), findsNothing);
  });

  Future<void> openHeadphones(WidgetTester tester) async {
    await tester.tap(find.text('Katalog'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kulaklık'));
    await tester.pumpAndSettle();
  }

  testWidgets('Home forwards search and category to the catalog', (
    tester,
  ) async {
    await tester.pumpWidget(NovaShopApp(service: service));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), ' KLAV ');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();
    expect(find.text('Klavye'), findsOneWidget);
    expect(find.text('Kulaklık'), findsNothing);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ses ve müzik'));
    await tester.pumpAndSettle();
    expect(find.text('Kulaklık'), findsOneWidget);
    expect(find.text('Klavye'), findsNothing);
  });

  testWidgets('Cart persists across navigation and allows editing', (
    tester,
  ) async {
    await tester.pumpWidget(NovaShopApp(service: service));
    await openHeadphones(tester);
    await tester.ensureVisible(find.text('Sepete ekle'));
    await tester.tap(find.text('Sepete ekle'));
    await tester.pumpAndSettle();
    expect(find.byType(SnackBar), findsOneWidget);
    await tester.tap(find.byTooltip('Sepeti görüntüle'));
    await tester.pumpAndSettle();
    expect(find.text('1 ürün'), findsOneWidget);
    await tester.tap(find.byTooltip('Adedi artır'));
    await tester.pumpAndSettle();
    expect(find.text('259,80 TL'), findsNWidgets(2));
    expect(find.byType(SnackBar), findsNothing);
    await tester.tap(find.byTooltip('Adedi azalt'));
    await tester.pumpAndSettle();
    expect(find.text('1 adet'), findsOneWidget);
    await tester.tap(find.byTooltip('Sepetten çıkar'));
    await tester.pumpAndSettle();
    expect(find.text('Sepetin boş'), findsOneWidget);
  });

  testWidgets('Search combines with category and opens the filtered product', (
    tester,
  ) async {
    await tester.pumpWidget(NovaShopApp(service: service));
    await tester.tap(find.text('Katalog'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ses ve müzik'));
    await tester.pumpAndSettle();
    expect(find.text('Klavye'), findsNothing);
    await tester.enterText(find.byType(TextField), ' KLAV ');
    await tester.pumpAndSettle();
    expect(find.text('Ürün bulunamadı.'), findsOneWidget);
    await tester.tap(find.text('Tümü'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Klavye'));
    await tester.pumpAndSettle();
    expect(find.text('Sessiz tuşlar'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Kulaklık'), findsNothing);
    expect(find.text('Klavye'), findsOneWidget);
  });

  testWidgets('Detail uses the supplied price, description and stock', (
    tester,
  ) async {
    await tester.pumpWidget(NovaShopApp(service: service));
    Navigator.pushNamed<void>(
      tester.element(find.byType(Scaffold)),
      AppRoutes.detail,
      arguments: const Product(
        id: 'keyboard',
        name: 'Klavye',
        category: 'Bilgisayar',
        description: 'Sessiz tuşlar',
        unitPriceMinor: 25005,
        stock: 2,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Klavye'), findsOneWidget);
    expect(find.text('Bilgisayar'), findsOneWidget);
    expect(find.text('Sessiz tuşlar'), findsOneWidget);
    expect(find.text('250,05 TL'), findsOneWidget);
    expect(find.text('Stok: 2'), findsOneWidget);
    await tester.tap(find.byTooltip('Adedi artır'));
    await tester.pumpAndSettle();
    expect(find.text('Toplam: 500,10 TL'), findsOneWidget);
    expect(
      tester
          .widget<IconButton>(find.widgetWithIcon(IconButton, Icons.add))
          .onPressed,
      isNull,
    );
  });

  testWidgets('Missing or mistyped arguments allow going back', (tester) async {
    await tester.pumpWidget(NovaShopApp(service: service));
    for (final value in [null, 'Kulaklık']) {
      Navigator.pushNamed<void>(
        tester.element(find.byType(Scaffold)),
        AppRoutes.detail,
        arguments: value,
      );
      await tester.pumpAndSettle();
      expect(find.text('Ürün bilgisi geçersiz.'), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('Öne çıkanlar'), findsOneWidget);
    }
  });

  testWidgets('Navigation preserves quantity and returns one page at a time', (
    tester,
  ) async {
    await tester.pumpWidget(NovaShopApp(service: service));
    await tester.tap(find.text('Katalog'));
    await tester.pumpAndSettle();
    expect(find.text('Ürün kataloğu'), findsOneWidget);
    expect(
      ModalRoute.of(tester.element(find.byType(CatalogScreen)))!.settings.name,
      AppRoutes.catalog,
    );

    await tester.tap(find.text('Kulaklık'));
    await tester.pumpAndSettle();
    expect(find.text('Ürün detayı'), findsOneWidget);
    final settings = ModalRoute.of(
      tester.element(find.byType(ProductDetailScreen)),
    )!.settings;
    expect(settings.name, AppRoutes.detail);
    expect((settings.arguments as Product).toJson(), sampleProduct.toJson());
    await tester.tap(find.byTooltip('Adedi artır'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Sepeti görüntüle'));
    await tester.pumpAndSettle();
    expect(find.text('Sepetin boş'), findsOneWidget);
    expect(
      ModalRoute.of(tester.element(find.byType(CartScreen)))!.settings.name,
      AppRoutes.cart,
    );

    await tester.tap(find.text('Alışverişe devam et'));
    await tester.pumpAndSettle();
    expect(find.text('Ürün detayı'), findsOneWidget);
    expect(find.text('2 adet'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Ürün kataloğu'), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Öne çıkanlar'), findsOneWidget);
    await openHeadphones(tester);
    expect(find.text('1 adet'), findsOneWidget);
  });

  testWidgets('Catalog shows the sample product', (tester) async {
    await tester.pumpWidget(MaterialApp(home: CatalogScreen(service: service)));
    await tester.pumpAndSettle();
    expect(find.text('Ürün kataloğu'), findsOneWidget);
    expect(find.widgetWithText(ListTile, 'Kulaklık'), findsOneWidget);
    expect(find.byType(GridView), findsOneWidget);
    await tester.tap(find.byTooltip('Liste görünümü'));
    await tester.pumpAndSettle();
    expect(find.byType(ListView), findsOneWidget);
    expect(find.widgetWithText(ListTile, 'Kulaklık'), findsOneWidget);
  });

  testWidgets('Product detail supports quantity selection', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ProductDetailScreen()));
    expect(find.text('Ürün detayı'), findsOneWidget);
    await tester.tap(find.byTooltip('Adedi artır'));
    await tester.pumpAndSettle();
    expect(find.text('Toplam: 259,80 TL'), findsOneWidget);
  });

  testWidgets('Cart starts empty', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: CartScreen()));
    expect(find.text('Sepetim'), findsOneWidget);
    expect(find.text('Sepetin boş'), findsOneWidget);
  });

  testWidgets('System theme changes preserve the selected quantity', (
    tester,
  ) async {
    final platform = tester.platformDispatcher;
    addTearDown(platform.clearPlatformBrightnessTestValue);
    platform.platformBrightnessTestValue = Brightness.light;
    await tester.pumpWidget(NovaShopApp(service: service));
    await openHeadphones(tester);
    ThemeData currentTheme() =>
        Theme.of(tester.element(find.widgetWithText(Card, 'Kulaklık')));
    final light = currentTheme();
    expect(light.brightness, Brightness.light);
    await tester.tap(find.byTooltip('Adedi artır'));
    await tester.pumpAndSettle();

    platform.platformBrightnessTestValue = Brightness.dark;
    await tester.pumpAndSettle();
    final dark = currentTheme();
    expect(dark.brightness, Brightness.dark);
    expect(dark.useMaterial3, isTrue);
    expect(dark.cardTheme.color, dark.colorScheme.surface);
    expect(dark.cardTheme.color, isNot(light.cardTheme.color));
    expect(find.text('2 adet'), findsOneWidget);
    expect(find.text('Toplam: 259,80 TL'), findsOneWidget);
  });

  testWidgets('Home shows photo selections and quantity belongs to detail', (
    tester,
  ) async {
    await tester.pumpWidget(NovaShopApp(service: service));

    await tester.pumpAndSettle();
    expect(find.widgetWithText(AppBar, 'NovaShop'), findsOneWidget);
    expect(find.text('Öne çıkanlar'), findsOneWidget);
    expect(find.text('Kulaklık'), findsNothing);
    expect(find.text('Sepete ekle'), findsNothing);
    expect(find.text('iPhone 15 Pro'), findsOneWidget);
    await openHeadphones(tester);
    expect(find.text('Kulaklık'), findsOneWidget);
    expect(find.text('Ses ve müzik'), findsOneWidget);
    expect(find.text('Stok: 3'), findsOneWidget);
    expect(find.text('129,90 TL'), findsOneWidget);
    expect(find.text('1 adet'), findsOneWidget);
    expect(
      Theme.of(tester.element(find.byType(Scaffold))).useMaterial3,
      isTrue,
    );
  });

  testWidgets('Quantity increases and decreases with a minimum of one', (
    tester,
  ) async {
    await tester.pumpWidget(NovaShopApp(service: service));
    await openHeadphones(tester);
    final decrease = find.widgetWithIcon(IconButton, Icons.remove);
    expect(tester.widget<IconButton>(decrease).onPressed, isNull);

    await tester.tap(find.byTooltip('Adedi artır'));
    await tester.pumpAndSettle();
    expect(find.text('2 adet'), findsOneWidget);
    expect(find.text('Toplam: 259,80 TL'), findsOneWidget);

    await tester.tap(find.byTooltip('Adedi azalt'));
    await tester.pumpAndSettle();
    expect(find.text('1 adet'), findsOneWidget);
    expect(find.text('Toplam: 129,90 TL'), findsOneWidget);
    expect(tester.widget<IconButton>(decrease).onPressed, isNull);
  });

  testWidgets('Stock limits quantity and cart preview on a small screen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 480);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(NovaShopApp(service: service));
    await openHeadphones(tester);
    final increase = find.byTooltip('Adedi artır');
    await tester.ensureVisible(increase);
    for (var i = 0; i < 2; i++) {
      await tester.tap(increase);
      await tester.pumpAndSettle();
    }
    final plus = find.widgetWithIcon(IconButton, Icons.add);
    expect(tester.widget<IconButton>(plus).onPressed, isNull);
    expect(find.text('Toplam: 389,70 TL'), findsOneWidget);
    final add = find.text('Sepete ekle');
    await tester.ensureVisible(add);
    await tester.pumpAndSettle();
    await tester.tap(add);
    await tester.pumpAndSettle();
    expect(
      find.text('Örnek sepet: 3 adet kulaklık · 389,70 TL'),
      findsOneWidget,
    );
  });
}
