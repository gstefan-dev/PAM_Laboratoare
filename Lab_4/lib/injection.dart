import 'core/network/api_client.dart';
import 'data/datasources/store_remote_data_source.dart';
import 'data/repositories/store_repository_impl.dart';
import 'domain/repositories/store_repository.dart';
import 'domain/usecases/get_all_products.dart';
import 'domain/usecases/get_home_feed.dart';
import 'domain/usecases/get_initial_favorites.dart';
import 'domain/usecases/get_product_details.dart';

/// Dependency Injection manual: construim aici tot lanțul, o singură dată.
///
///   ApiClient → RemoteDataSource → RepositoryImpl → UseCases → Cubits
///
/// Restul aplicației primește use case-urile gata făcute și nu știe
/// de HTTP sau de clasele din Data.
class AppDependencies {
  final GetHomeFeed getHomeFeed;
  final GetAllProducts getAllProducts;
  final GetProductDetails getProductDetails;
  final GetInitialFavorites getInitialFavorites;

  const AppDependencies._({
    required this.getHomeFeed,
    required this.getAllProducts,
    required this.getProductDetails,
    required this.getInitialFavorites,
  });

  factory AppDependencies.create() {
    final apiClient = ApiClient();
    final remote = StoreRemoteDataSourceImpl(apiClient);
    return AppDependencies.fromRepository(StoreRepositoryImpl(remote));
  }

  /// Util în teste: dai un repository fals.
  factory AppDependencies.fromRepository(StoreRepository repository) => AppDependencies._(
        getHomeFeed: GetHomeFeed(repository),
        getAllProducts: GetAllProducts(repository),
        getProductDetails: GetProductDetails(repository),
        getInitialFavorites: GetInitialFavorites(repository),
      );
}
