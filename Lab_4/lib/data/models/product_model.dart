import '../../domain/entities/product.dart';

/// Model (DTO): forma produsului în JSON-ul de la server.
/// fromJson = deserializare (JSON → obiect), toJson = serializare (obiect → JSON),
/// toEntity = conversie în entitatea din Domain.
class ProductModel {
  final String id;
  final String name;
  final double price;
  final String currency;
  final String imageUrl;

  const ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.currency,
    required this.imageUrl,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
        id: json['id'] as String,
        name: json['name'] as String,
        price: (json['price'] as num).toDouble(),
        currency: json['currency'] as String? ?? 'USD',
        imageUrl: json['imageUrl'] as String? ?? '',
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'price': price,
        'currency': currency,
        'imageUrl': imageUrl,
      };

  Product toEntity() => Product(
        id: id,
        name: name,
        price: price,
        currency: currency,
        imageUrl: imageUrl,
      );
}

/// Ajutor: listă JSON → listă de modele.
List<T> parseList<T>(dynamic raw, T Function(Map<String, dynamic>) fromJson) =>
    (raw as List? ?? []).map((e) => fromJson(e as Map<String, dynamic>)).toList();
