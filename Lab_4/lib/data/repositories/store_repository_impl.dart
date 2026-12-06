import '../../core/error/exceptions.dart';
import '../../core/error/failures.dart';
import '../../domain/entities/home_feed.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/product_details.dart';
import '../../domain/repositories/store_repository.dart';
import '../datasources/store_remote_data_source.dart';
import '../models/home_feed_model.dart';
import '../models/product_details_model.dart';

/// Implementarea contractului din Domain.
/// 1. cere datele de la data source (API),
/// 2. transformă modelele în entități,
/// 3. transformă excepțiile tehnice în Failure,
/// 4. ține un cache în memorie, ca să nu cerem aceleași date de mai multe ori.
class StoreRepositoryImpl implements StoreRepository {
  final StoreRemoteDataSource _remote;

  StoreRepositoryImpl(this._remote);

  HomeFeedModel? _feedCache;
  ProductDetailsModel? _detailsCache;

  Future<HomeFeedModel> _feed({bool forceRefresh = false}) async {
    if (forceRefresh || _feedCache == null) {
      _feedCache = await _guard(_remote.fetchFeed);
    }
    return _feedCache!;
  }

  Future<ProductDetailsModel> _details({bool forceRefresh = false}) async {
    if (forceRefresh || _detailsCache == null) {
      _detailsCache = await _guard(_remote.fetchDetails);
    }
    return _detailsCache!;
  }

  @override
  Future<HomeFeed> getHomeFeed({bool forceRefresh = false}) async {
    final model = await _feed(forceRefresh: forceRefresh);
    return model.toEntity();
  }

  @override
  Future<List<Product>> getAllProducts({bool forceRefresh = false}) async {
    // cele două cereri pornesc în paralel
    final results = await Future.wait([
      _feed(forceRefresh: forceRefresh),
      _details(forceRefresh: forceRefresh),
    ]);
    final feed = results[0] as HomeFeedModel;
    final details = results[1] as ProductDetailsModel;

    // fără duplicate, după id
    final all = <String, Product>{};
    for (final p in [
      ...feed.featureProducts,
      ...feed.recommended,
      ...details.similarProducts,
    ]) {
      all[p.id] = p.toEntity();
    }
    return all.values.toList();
  }

  @override
  Future<ProductDetails> getProductDetails(String productId) async {
    final details = await _details();
    if (details.id == productId) return details.toEntity();

    // API-ul are detalii complete doar pentru un produs;
    // pentru celelalte construim detalii de bază din listă.
    final product = (await getAllProducts())
        .where((p) => p.id == productId)
        .firstOrNull;
    if (product == null) throw const NotFoundFailure();

    return ProductDetails.basic(
      product,
      similar: details.similarProducts.map((e) => e.toEntity()).toList(),
    );
  }

  @override
  Future<Set<String>> getInitialFavorites() async {
    final details = await _details();
    return {if (details.isFavorite) details.id};
  }

  /// Rulează o cerere și transformă excepțiile din Data în Failure din Domain.
  Future<T> _guard<T>(Future<T> Function() request) async {
    try {
      return await request();
    } on NetworkException {
      throw const NetworkFailure();
    } on ServerException catch (e) {
      throw ServerFailure(e.statusCode);
    } on ParsingException {
      throw const ParsingFailure();
    }
  }
}
