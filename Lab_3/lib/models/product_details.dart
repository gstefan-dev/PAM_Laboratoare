import 'package:flutter/material.dart';
import 'product.dart';

class ProductColor {
  final String id;
  final String name;
  final Color color;

  const ProductColor({required this.id, required this.name, required this.color});

  factory ProductColor.fromJson(Map<String, dynamic> json) => ProductColor(
        id: json['id'] as String,
        name: json['name'] as String,
        color: _hexToColor(json['value'] as String),
      );

  /// "#E9C5AC" -> Color(0xFFE9C5AC)
  static Color _hexToColor(String hex) =>
      Color(int.parse('FF${hex.replaceFirst('#', '')}', radix: 16));
}

class RatingStat {
  final int stars;
  final int percentage;

  const RatingStat({required this.stars, required this.percentage});

  factory RatingStat.fromJson(Map<String, dynamic> json) => RatingStat(
        stars: json['stars'] as int,
        percentage: json['percentage'] as int,
      );
}

class Review {
  final String author;
  final String avatarUrl;
  final double rating;
  final String createdAtLabel;
  final String text;

  const Review({
    required this.author,
    required this.avatarUrl,
    required this.rating,
    required this.createdAtLabel,
    required this.text,
  });

  factory Review.fromJson(Map<String, dynamic> json) => Review(
        author: json['author'] as String,
        avatarUrl: json['avatarUrl'] as String? ?? '',
        rating: (json['rating'] as num).toDouble(),
        createdAtLabel: json['createdAtLabel'] as String? ?? '',
        text: json['text'] as String,
      );
}

/// Toate datele pentru pagina de detalii.
class ProductDetails {
  final Product product;
  final List<String> galleryImageUrls;
  final double rating;
  final int ratingCount;
  final int reviewCount;
  final String description;
  final List<ProductColor> colors;
  final String? selectedColor;
  final List<String> sizes;
  final String? selectedSize;
  final Map<String, bool> sizeAvailability;
  final List<RatingStat> ratingBreakdown;
  final List<Review> reviews;
  final List<Product> similarProducts;
  final bool canAddToCart;
  final String addToCartLabel;

  const ProductDetails({
    required this.product,
    required this.galleryImageUrls,
    this.rating = 0,
    this.ratingCount = 0,
    this.reviewCount = 0,
    this.description = '',
    this.colors = const [],
    this.selectedColor,
    this.sizes = const [],
    this.selectedSize,
    this.sizeAvailability = const {},
    this.ratingBreakdown = const [],
    this.reviews = const [],
    this.similarProducts = const [],
    this.canAddToCart = true,
    this.addToCartLabel = 'Add To Cart',
  });

  factory ProductDetails.fromJson(Map<String, dynamic> json) {
    final actions = json['actions'] as Map<String, dynamic>? ?? {};
    return ProductDetails(
      product: Product(
        id: json['id'] as String,
        name: json['name'] as String,
        price: (json['price'] as num).toDouble(),
        currency: json['currency'] as String? ?? 'USD',
        imageUrl: json['mainImageUrl'] as String? ?? '',
      ),
      galleryImageUrls: List<String>.from(json['galleryImageUrls'] ?? []),
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      ratingCount: json['ratingCount'] as int? ?? 0,
      reviewCount: json['reviewCount'] as int? ?? 0,
      description: json['description'] as String? ?? '',
      colors: (json['availableColors'] as List? ?? [])
          .map((e) => ProductColor.fromJson(e))
          .toList(),
      selectedColor: json['selectedColor'] as String?,
      sizes: List<String>.from(json['availableSizes'] ?? []),
      selectedSize: json['selectedSize'] as String?,
      sizeAvailability: Map<String, bool>.from(json['sizeAvailability'] ?? {}),
      ratingBreakdown: (json['ratingBreakdown'] as List? ?? [])
          .map((e) => RatingStat.fromJson(e))
          .toList(),
      reviews: (json['reviews'] as List? ?? []).map((e) => Review.fromJson(e)).toList(),
      similarProducts: (json['similarProducts'] as List? ?? [])
          .map((e) => Product.fromJson(e))
          .toList(),
      canAddToCart: actions['canAddToCart'] as bool? ?? true,
      addToCartLabel: actions['addToCartLabel'] as String? ?? 'Add To Cart',
    );
  }

  /// Pentru produsele fără detalii în JSON: doar poza, numele și prețul.
  factory ProductDetails.basic(Product product, {List<Product> similar = const []}) =>
      ProductDetails(
        product: product,
        galleryImageUrls: [product.imageUrl],
        similarProducts: similar,
      );

  bool isSizeAvailable(String size) => sizeAvailability[size] ?? true;
}
