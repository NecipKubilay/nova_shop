import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nova_shop/app.dart';

void main() {
  testWidgets('System theme changes preserve the selected quantity', (
    tester,
  ) async {
    final platform = tester.platformDispatcher;
    addTearDown(platform.clearPlatformBrightnessTestValue);
    platform.platformBrightnessTestValue = Brightness.light;
    await tester.pumpWidget(const NovaShopApp());
    ThemeData currentTheme() => Theme.of(tester.element(find.byType(Card)));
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

  testWidgets('NovaShop opens with a title and one product selected', (
    tester,
  ) async {
    await tester.pumpWidget(const NovaShopApp());

    expect(find.widgetWithText(AppBar, 'NovaShop'), findsOneWidget);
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
    await tester.pumpWidget(const NovaShopApp());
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
    await tester.pumpWidget(const NovaShopApp());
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
