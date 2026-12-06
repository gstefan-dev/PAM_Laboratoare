/// Un produs simplu (card din listă).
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

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json['id'] as String,
        name: json['name'] as String,
        price: (json['price'] as num).toDouble(),
        currency: json['currency'] as String? ?? 'USD',
        imageUrl: json['imageUrl'] as String? ?? '',
      );

  String get priceText => '\$ ${price.toStringAsFixed(2)}';
}
