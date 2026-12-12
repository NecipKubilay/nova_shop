import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nova_shop/app.dart';

void main() {
  testWidgets('NovaShop opens with a title and a centered greeting', (
    tester,
  ) async {
    await tester.pumpWidget(const NovaShopApp());

    expect(find.widgetWithText(AppBar, 'NovaShop'), findsOneWidget);
    expect(find.widgetWithText(Center, 'Hello World'), findsOneWidget);
    expect(
      Theme.of(tester.element(find.byType(Scaffold))).useMaterial3,
      isTrue,
    );
  });
}
