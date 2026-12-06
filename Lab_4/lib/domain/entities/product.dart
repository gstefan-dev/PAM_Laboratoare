/// Entitate: un produs simplu (card din listă).
/// Domain = Dart pur: nu știe de JSON, HTTP sau Flutter.
class Product {
  final String id;
  final String name;
  final double price;
  final String currency;
  final String imageUrl;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.currency,
    required this.imageUrl,
  });

  String get priceText => '\$ ${price.toStringAsFixed(2)}';
}
