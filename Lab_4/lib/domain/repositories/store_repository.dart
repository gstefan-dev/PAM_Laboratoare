import '../entities/home_feed.dart';
import '../entities/product.dart';
import '../entities/product_details.dart';

abstract interface class StoreRepository {
  Future<HomeFeed> getHomeFeed({bool forceRefresh = false});

  Future<List<Product>> getAllProducts({bool forceRefresh = false});

  Future<ProductDetails> getProductDetails(String productId);

  Future<Set<String>> getInitialFavorites();
}
