import 'package:flutter_test/flutter_test.dart';

int calculateTotal(int unitPriceInKurus, int quantity) {
  return unitPriceInKurus * quantity;
}

String stockLabel(int? stock) {
  if (stock == null) {
    return 'Stok bilinmiyor';
  }
  return stock > 0 ? 'Stokta' : 'Tükendi';
}

void main() {
  test('Adding a second item updates the total in kurus', () {
    const String productName = 'Kulaklık';
    const int unitPriceInKurus = 12990;
    var quantity = 1;
    quantity++;

    final total = calculateTotal(unitPriceInKurus, quantity);
    final double totalInLira = total / 100;

    expect(total, 25980);
    expect('$productName x $quantity', 'Kulaklık x 2');
    expect(totalInLira.toStringAsFixed(2), '259.80');
  });

  test('A list keeps repeated categories and a set removes duplicates', () {
    const List<String> categories = ['Ses', 'Bilgisayar', 'Ses'];
    final Set<String> uniqueCategories = categories.toSet();

    expect(categories.length, 3);
    expect(categories.first, 'Ses');
    expect(uniqueCategories, {'Ses', 'Bilgisayar'});
  });

  test('Missing stock information is distinct from zero stock', () {
    const Map<String, int> stockByProduct = {'Kulaklık': 3, 'Klavye': 0};
    final int? stock = stockByProduct['Kulaklık'];
    final bool canAddToCart = stock != null && stock > 0;

    expect(canAddToCart, isTrue);
    expect(stockLabel(stock), 'Stokta');
    expect(stockLabel(stockByProduct['Klavye']), 'Tükendi');
    expect(stockLabel(stockByProduct['Fare']), 'Stok bilinmiyor');
  });
}
