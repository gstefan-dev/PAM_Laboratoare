import 'product.dart';

class ProductColor {
  final String id;
  final String name;

  /// Culoarea ca număr ARGB (ex. 0xFFE9C5AC) — Domain nu depinde de Flutter.
  final int argb;

  const ProductColor({required this.id, required this.name, required this.argb});
}

class RatingStat {
  final int stars;
  final int percentage;

  const RatingStat({required this.stars, required this.percentage});
}

class Review {
  final String id;
  final String author;
  final String avatarUrl;
  final double rating;
  final String createdAtLabel;
  final String text;

  const Review({
    required this.id,
    required this.author,
    required this.avatarUrl,
    required this.rating,
    required this.createdAtLabel,
    required this.text,
  });
}

/// Entitate: pagina de detalii (răspunsul de la /feed/details).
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
  final bool isFavorite;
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
    this.isFavorite = false,
    this.canAddToCart = true,
    this.addToCartLabel = 'Add To Cart',
  });

  /// Pentru produsele fără detalii pe server: doar poza, numele și prețul.
  factory ProductDetails.basic(Product product, {List<Product> similar = const []}) =>
      ProductDetails(
        product: product,
        galleryImageUrls: [product.imageUrl],
        similarProducts: similar,
      );

  bool isSizeAvailable(String size) => sizeAvailability[size] ?? true;
}
