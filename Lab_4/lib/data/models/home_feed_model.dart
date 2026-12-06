import '../../domain/entities/home_feed.dart';
import 'product_model.dart';

class CategoryModel {
  final String id;
  final String name;
  final bool selected;
  final String iconUrl;

  const CategoryModel({
    required this.id,
    required this.name,
    required this.selected,
    required this.iconUrl,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) => CategoryModel(
        id: json['id'] as String,
        name: json['name'] as String,
        selected: json['selected'] as bool? ?? false,
        iconUrl: json['iconUrl'] as String? ?? '',
      );

  Map<String, dynamic> toJson() =>
      {'id': id, 'name': name, 'selected': selected, 'iconUrl': iconUrl};

  StoreCategory toEntity() => StoreCategory(id: id, name: name, selected: selected);
}

class HeroBannerModel {
  final String id;
  final String title;
  final String imageUrl;
  final String action;
  final int slides;
  final int activeSlide;

  const HeroBannerModel({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.action,
    required this.slides,
    required this.activeSlide,
  });

  factory HeroBannerModel.fromJson(Map<String, dynamic> json) => HeroBannerModel(
        id: json['id'] as String? ?? '',
        title: json['title'] as String,
        imageUrl: json['imageUrl'] as String,
        action: json['action'] as String? ?? '',
        slides: json['slides'] as int? ?? 1,
        activeSlide: json['activeSlide'] as int? ?? 0,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'imageUrl': imageUrl,
        'action': action,
        'slides': slides,
        'activeSlide': activeSlide,
      };

  HeroBannerData toEntity() => HeroBannerData(
        title: title,
        imageUrl: imageUrl,
        slides: slides,
        activeSlide: activeSlide,
      );
}

/// Folosit pentru newCollection, topCollections și categoryPromos.
class PromoModel {
  final String id;
  final String label;
  final String title;
  final String imageUrl;

  /// În JSON eticheta se numește "label" la colecții și "category" la promo-uri.
  final String labelKey;

  const PromoModel({
    required this.id,
    required this.label,
    required this.title,
    required this.imageUrl,
    this.labelKey = 'label',
  });

  factory PromoModel.fromJson(Map<String, dynamic> json, {String labelKey = 'label'}) =>
      PromoModel(
        id: json['id'] as String? ?? '',
        label: json[labelKey] as String? ?? '',
        title: json['title'] as String,
        imageUrl: json['imageUrl'] as String,
        labelKey: labelKey,
      );

  Map<String, dynamic> toJson() =>
      {'id': id, labelKey: label, 'title': title, 'imageUrl': imageUrl};

  PromoData toEntity() => PromoData(id: id, label: label, title: title, imageUrl: imageUrl);
}

/// Răspunsul complet de la GET /feed.
class HomeFeedModel {
  final String storeName;
  final List<CategoryModel> categories;
  final HeroBannerModel heroBanner;
  final List<ProductModel> featureProducts;
  final PromoModel newCollection;
  final List<ProductModel> recommended;
  final List<PromoModel> topCollections;
  final List<PromoModel> categoryPromos;

  const HomeFeedModel({
    required this.storeName,
    required this.categories,
    required this.heroBanner,
    required this.featureProducts,
    required this.newCollection,
    required this.recommended,
    required this.topCollections,
    required this.categoryPromos,
  });

  factory HomeFeedModel.fromJson(Map<String, dynamic> json) => HomeFeedModel(
        storeName: json['storeName'] as String,
        categories: parseList(json['categories'], CategoryModel.fromJson),
        heroBanner: HeroBannerModel.fromJson(json['heroBanner'] as Map<String, dynamic>),
        featureProducts: parseList(json['featureProducts'], ProductModel.fromJson),
        newCollection: PromoModel.fromJson(json['newCollection'] as Map<String, dynamic>),
        recommended: parseList(json['recommended'], ProductModel.fromJson),
        topCollections: parseList(json['topCollections'], PromoModel.fromJson),
        categoryPromos: parseList(
          json['categoryPromos'],
          (e) => PromoModel.fromJson(e, labelKey: 'category'),
        ),
      );

  Map<String, dynamic> toJson() => {
        'storeName': storeName,
        'categories': categories.map((e) => e.toJson()).toList(),
        'heroBanner': heroBanner.toJson(),
        'featureProducts': featureProducts.map((e) => e.toJson()).toList(),
        'newCollection': newCollection.toJson(),
        'recommended': recommended.map((e) => e.toJson()).toList(),
        'topCollections': topCollections.map((e) => e.toJson()).toList(),
        'categoryPromos': categoryPromos.map((e) => e.toJson()).toList(),
      };

  HomeFeed toEntity() => HomeFeed(
        storeName: storeName,
        categories: categories.map((e) => e.toEntity()).toList(),
        heroBanner: heroBanner.toEntity(),
        featureProducts: featureProducts.map((e) => e.toEntity()).toList(),
        newCollection: newCollection.toEntity(),
        recommended: recommended.map((e) => e.toEntity()).toList(),
        topCollections: topCollections.map((e) => e.toEntity()).toList(),
        categoryPromos: categoryPromos.map((e) => e.toEntity()).toList(),
      );
}
