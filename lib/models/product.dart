class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.unitPriceMinor,
    required this.stock,
    this.imagePath,
    this.currency = 'TRY',
  });

  final String id;
  final String name;
  final String category;
  final String description;
  final int unitPriceMinor;
  final int stock;
  final String? imagePath;
  final String currency;

  factory Product.fromJson(Map<String, dynamic> json) {
    String readText(String key) {
      final value = json[key];
      if (value is String && value.trim().isNotEmpty) return value.trim();
      throw FormatException('Geçersiz alan: $key');
    }

    int readNumber(String key) {
      final value = json[key];
      if (value is int && value >= 0) return value;
      throw FormatException('Geçersiz alan: $key');
    }

    final currency = json['currency'] ?? 'TRY';
    if (currency != 'TRY' && currency != 'USD') {
      throw const FormatException('Geçersiz para birimi.');
    }
    return Product(
      currency: currency,
      id: readText('id'),
      name: readText('name'),
      category: readText('category'),
      description: readText('description'),
      unitPriceMinor: readNumber('unitPriceMinor'),
      stock: readNumber('stock'),
      imagePath: json['imagePath'] == null ? null : readText('imagePath'),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'currency': currency,
    'name': name,
    'category': category,
    'description': description,
    'unitPriceMinor': unitPriceMinor,
    'stock': stock,
    'imagePath': imagePath,
  };

  String priceFor(int quantity) =>
      formatPrice(unitPriceMinor * quantity, currency);

  static String formatPrice(int total, String currency) {
    final fraction = (total % 100).toString().padLeft(2, '0');
    final symbol = currency == 'TRY' ? 'TL' : currency;
    return '${total ~/ 100},$fraction $symbol';
  }
}
