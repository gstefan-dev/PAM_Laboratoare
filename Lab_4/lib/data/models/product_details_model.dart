import '../../domain/entities/product.dart';
import '../../domain/entities/product_details.dart';
import 'product_model.dart';

class ProductColorModel {
  final String id;
  final String name;
  final String value; // "#E9C5AC"

  const ProductColorModel({required this.id, required this.name, required this.value});

  factory ProductColorModel.fromJson(Map<String, dynamic> json) => ProductColorModel(
        id: json['id'] as String,
        name: json['name'] as String,
        value: json['value'] as String,
      );

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'value': value};

  /// "#E9C5AC" -> 0xFFE9C5AC
  ProductColor toEntity() => ProductColor(
        id: id,
        name: name,
        argb: int.parse('FF${value.replaceFirst('#', '')}', radix: 16),
      );
}

class RatingStatModel {
  final int stars;
  final int percentage;

  const RatingStatModel({required this.stars, required this.percentage});

  factory RatingStatModel.fromJson(Map<String, dynamic> json) => RatingStatModel(
        stars: json['stars'] as int,
        percentage: json['percentage'] as int,
      );

  Map<String, dynamic> toJson() => {'stars': stars, 'percentage': percentage};

  RatingStat toEntity() => RatingStat(stars: stars, percentage: percentage);
}

class ReviewModel {
  final String id;
  final String author;
  final String avatarUrl;
  final double rating;
  final String createdAtLabel;
  final String text;

  const ReviewModel({
    required this.id,
    required this.author,
    required this.avatarUrl,
    required this.rating,
    required this.createdAtLabel,
    required this.text,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) => ReviewModel(
        id: json['id'] as String? ?? '',
        author: json['author'] as String,
        avatarUrl: json['avatarUrl'] as String? ?? '',
        rating: (json['rating'] as num).toDouble(),
        createdAtLabel: json['createdAtLabel'] as String? ?? '',
        text: json['text'] as String,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'author': author,
        'avatarUrl': avatarUrl,
        'rating': rating,
        'createdAtLabel': createdAtLabel,
        'text': text,
      };

  Review toEntity() => Review(
        id: id,
        author: author,
        avatarUrl: avatarUrl,
        rating: rating,
        createdAtLabel: createdAtLabel,
        text: text,
      );
}

/// Răspunsul de la GET /feed/details → câmpul "product".
class ProductDetailsModel {
  final String id;
  final String name;
  final double price;
  final String currency;
  final String mainImageUrl;
  final List<String> galleryImageUrls;
  final double rating;
  final int ratingCount;
  final int reviewCount;
  final String description;
  final bool descriptionExpanded;
  final List<ProductColorModel> availableColors;
  final String? selectedColor;
  final List<String> availableSizes;
  final String? selectedSize;
  final Map<String, bool> sizeAvailability;
  final List<RatingStatModel> ratingBreakdown;
  final List<ReviewModel> reviews;
  final List<ProductModel> similarProducts;
  final bool isFavorite;
  final bool canAddToCart;
  final String addToCartLabel;

  const ProductDetailsModel({
    required this.id,
    required this.name,
    required this.price,
    required this.currency,
    required this.mainImageUrl,
    required this.galleryImageUrls,
    required this.rating,
    required this.ratingCount,
    required this.reviewCount,
    required this.description,
    required this.descriptionExpanded,
    required this.availableColors,
    required this.selectedColor,
    required this.availableSizes,
    required this.selectedSize,
    required this.sizeAvailability,
    required this.ratingBreakdown,
    required this.reviews,
    required this.similarProducts,
    required this.isFavorite,
    required this.canAddToCart,
    required this.addToCartLabel,
  });

  /// Primește tot răspunsul: { "product": { ... } }
  factory ProductDetailsModel.fromResponse(Map<String, dynamic> json) =>
      ProductDetailsModel.fromJson(json['product'] as Map<String, dynamic>);

  factory ProductDetailsModel.fromJson(Map<String, dynamic> json) {
    final actions = json['actions'] as Map<String, dynamic>? ?? const {};
    return ProductDetailsModel(
      id: json['id'] as String,
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(),
      currency: json['currency'] as String? ?? 'USD',
      mainImageUrl: json['mainImageUrl'] as String? ?? '',
      galleryImageUrls: List<String>.from(json['galleryImageUrls'] as List? ?? const []),
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      ratingCount: json['ratingCount'] as int? ?? 0,
      reviewCount: json['reviewCount'] as int? ?? 0,
      description: json['description'] as String? ?? '',
      descriptionExpanded: json['descriptionExpanded'] as bool? ?? false,
      availableColors: parseList(json['availableColors'], ProductColorModel.fromJson),
      selectedColor: json['selectedColor'] as String?,
      availableSizes: List<String>.from(json['availableSizes'] as List? ?? const []),
      selectedSize: json['selectedSize'] as String?,
      sizeAvailability:
          Map<String, bool>.from(json['sizeAvailability'] as Map? ?? const {}),
      ratingBreakdown: parseList(json['ratingBreakdown'], RatingStatModel.fromJson),
      reviews: parseList(json['reviews'], ReviewModel.fromJson),
      similarProducts: parseList(json['similarProducts'], ProductModel.fromJson),
      isFavorite: actions['isFavorite'] as bool? ?? false,
      canAddToCart: actions['canAddToCart'] as bool? ?? true,
      addToCartLabel: actions['addToCartLabel'] as String? ?? 'Add To Cart',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'price': price,
        'currency': currency,
        'mainImageUrl': mainImageUrl,
        'galleryImageUrls': galleryImageUrls,
        'rating': rating,
        'ratingCount': ratingCount,
        'reviewCount': reviewCount,
        'description': description,
        'descriptionExpanded': descriptionExpanded,
        'availableColors': availableColors.map((e) => e.toJson()).toList(),
        'selectedColor': selectedColor,
        'availableSizes': availableSizes,
        'selectedSize': selectedSize,
        'sizeAvailability': sizeAvailability,
        'ratingBreakdown': ratingBreakdown.map((e) => e.toJson()).toList(),
        'reviews': reviews.map((e) => e.toJson()).toList(),
        'similarProducts': similarProducts.map((e) => e.toJson()).toList(),
        'actions': {
          'isFavorite': isFavorite,
          'canAddToCart': canAddToCart,
          'addToCartLabel': addToCartLabel,
        },
      };

  ProductDetails toEntity() => ProductDetails(
        product: Product(
          id: id,
          name: name,
          price: price,
          currency: currency,
          imageUrl: mainImageUrl,
        ),
        galleryImageUrls: galleryImageUrls,
        rating: rating,
        ratingCount: ratingCount,
        reviewCount: reviewCount,
        description: description,
        colors: availableColors.map((e) => e.toEntity()).toList(),
        selectedColor: selectedColor,
        sizes: availableSizes,
        selectedSize: selectedSize,
        sizeAvailability: sizeAvailability,
        ratingBreakdown: ratingBreakdown.map((e) => e.toEntity()).toList(),
        reviews: reviews.map((e) => e.toEntity()).toList(),
        similarProducts: similarProducts.map((e) => e.toEntity()).toList(),
        isFavorite: isFavorite,
        canAddToCart: canAddToCart,
        addToCartLabel: addToCartLabel,
      );
}
