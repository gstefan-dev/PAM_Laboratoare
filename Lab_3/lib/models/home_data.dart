import 'product.dart';

class StoreCategory {
  final String id;
  final String name;
  final bool selected;

  const StoreCategory({required this.id, required this.name, required this.selected});

  factory StoreCategory.fromJson(Map<String, dynamic> json) => StoreCategory(
        id: json['id'] as String,
        name: json['name'] as String,
        selected: json['selected'] as bool? ?? false,
      );
}

class HeroBannerData {
  final String title;
  final String imageUrl;
  final int slides;
  final int activeSlide;

  const HeroBannerData({
    required this.title,
    required this.imageUrl,
    required this.slides,
    required this.activeSlide,
  });

  factory HeroBannerData.fromJson(Map<String, dynamic> json) => HeroBannerData(
        title: json['title'] as String,
        imageUrl: json['imageUrl'] as String,
        slides: json['slides'] as int? ?? 1,
        activeSlide: json['activeSlide'] as int? ?? 0,
      );
}

/// Banner cu etichetă mică + titlu + poză (New Collection, Top Collection, promo-uri).
class PromoData {
  final String id;
  final String label;
  final String title;
  final String imageUrl;

  const PromoData({
    required this.id,
    required this.label,
    required this.title,
    required this.imageUrl,
  });

  /// [labelKey] diferă în JSON: "label" la colecții, "category" la promo-uri.
  factory PromoData.fromJson(Map<String, dynamic> json, {String labelKey = 'label'}) =>
      PromoData(
        id: json['id'] as String? ?? '',
        label: json[labelKey] as String? ?? '',
        title: json['title'] as String,
        imageUrl: json['imageUrl'] as String,
      );
}

/// Toate datele pentru ecranul Home.
class HomeData {
  final String storeName;
  final List<StoreCategory> categories;
  final HeroBannerData heroBanner;
  final List<Product> featureProducts;
  final PromoData newCollection;
  final List<Product> recommended;
  final List<PromoData> topCollections;
  final List<PromoData> categoryPromos;

  const HomeData({
    required this.storeName,
    required this.categories,
    required this.heroBanner,
    required this.featureProducts,
    required this.newCollection,
    required this.recommended,
    required this.topCollections,
    required this.categoryPromos,
  });

  factory HomeData.fromJson(Map<String, dynamic> json) => HomeData(
        storeName: json['storeName'] as String,
        categories: _list(json['categories'], StoreCategory.fromJson),
        heroBanner: HeroBannerData.fromJson(json['heroBanner']),
        featureProducts: _list(json['featureProducts'], Product.fromJson),
        newCollection: PromoData.fromJson(json['newCollection']),
        recommended: _list(json['recommended'], Product.fromJson),
        topCollections: _list(json['topCollections'], PromoData.fromJson),
        categoryPromos: _list(
          json['categoryPromos'],
          (e) => PromoData.fromJson(e, labelKey: 'category'),
        ),
      );

  /// Home e „gol” dacă nu are niciun produs de afișat.
  bool get isEmpty => featureProducts.isEmpty && recommended.isEmpty;
}

/// Transformă o listă JSON într-o listă de obiecte.
List<T> _list<T>(dynamic raw, T Function(Map<String, dynamic>) fromJson) =>
    (raw as List? ?? []).map((e) => fromJson(e as Map<String, dynamic>)).toList();
