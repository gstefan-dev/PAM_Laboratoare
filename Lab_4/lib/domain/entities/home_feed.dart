import 'product.dart';

class StoreCategory {
  final String id;
  final String name;
  final bool selected;

  const StoreCategory({required this.id, required this.name, required this.selected});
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
}

/// Entitate: tot ce afișează ecranul Home (răspunsul de la /feed).
class HomeFeed {
  final String storeName;
  final List<StoreCategory> categories;
  final HeroBannerData heroBanner;
  final List<Product> featureProducts;
  final PromoData newCollection;
  final List<Product> recommended;
  final List<PromoData> topCollections;
  final List<PromoData> categoryPromos;

  const HomeFeed({
    required this.storeName,
    required this.categories,
    required this.heroBanner,
    required this.featureProducts,
    required this.newCollection,
    required this.recommended,
    required this.topCollections,
    required this.categoryPromos,
  });

  bool get isEmpty => featureProducts.isEmpty && recommended.isEmpty;
}
