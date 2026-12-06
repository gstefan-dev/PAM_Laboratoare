import 'package:flutter_test/flutter_test.dart';
import 'package:lab2/core/error/failures.dart';
import 'package:lab2/domain/entities/home_feed.dart';
import 'package:lab2/domain/entities/product.dart';
import 'package:lab2/domain/entities/product_details.dart';
import 'package:lab2/domain/repositories/store_repository.dart';
import 'package:lab2/domain/usecases/get_all_products.dart';
import 'package:lab2/domain/usecases/get_initial_favorites.dart';
import 'package:lab2/presentation/cubits/catalog/catalog_cubit.dart';
import 'package:lab2/presentation/cubits/catalog/catalog_state.dart';
import 'package:lab2/presentation/cubits/favorites/favorites_cubit.dart';

/// Repository fals: datele vin din memorie, fără internet.
/// Datorită Clean Architecture, Cubit-ul nu observă diferența.
class FakeRepository implements StoreRepository {
  final List<Product> products;
  final bool fail;
  FakeRepository(this.products, {this.fail = false});

  @override
  Future<List<Product>> getAllProducts({bool forceRefresh = false}) async {
    if (fail) throw const NetworkFailure();
    return products;
  }

  @override
  Future<Set<String>> getInitialFavorites() async => {};

  @override
  Future<HomeFeed> getHomeFeed({bool forceRefresh = false}) => throw UnimplementedError();

  @override
  Future<ProductDetails> getProductDetails(String productId) => throw UnimplementedError();
}

Product _p(String id, String name, double price) =>
    Product(id: id, name: name, price: price, currency: 'USD', imageUrl: '');

CatalogCubit _catalog(StoreRepository repo, [FavoritesCubit? favorites]) => CatalogCubit(
      GetAllProducts(repo),
      favorites ?? FavoritesCubit(GetInitialFavorites(repo)),
    );

void main() {
  final repo = FakeRepository([
    _p('1', 'Turtleneck Sweater', 39.99),
    _p('2', 'Long Sleeve Dress', 45),
    _p('3', 'Sportwear Set', 80),
  ]);

  test('căutarea filtrează după nume', () async {
    final cubit = _catalog(repo);
    await cubit.load();

    cubit.search('dress');
    final state = cubit.state as CatalogSuccess;
    expect(state.products.map((p) => p.name), ['Long Sleeve Dress']);
  });

  test('sortarea după preț descrescător', () async {
    final cubit = _catalog(repo);
    await cubit.load();

    cubit.setSort(CatalogSort.priceDesc);
    final state = cubit.state as CatalogSuccess;
    expect(state.products.first.name, 'Sportwear Set');
  });

  test('fără rezultate -> CatalogEmpty', () async {
    final cubit = _catalog(repo);
    await cubit.load();

    cubit.search('xyz');
    expect(cubit.state, isA<CatalogEmpty>());
  });

  test('filtrul Favorites arată doar favoritele', () async {
    final favorites = FavoritesCubit(GetInitialFavorites(repo));
    final cubit = _catalog(repo, favorites);
    await cubit.load();

    favorites.toggle('3');
    cubit.setFilter(CatalogFilter.favorites);
    final state = cubit.state as CatalogSuccess;
    expect(state.products.map((p) => p.id), ['3']);
  });

  test('fără internet -> CatalogError cu mesajul din Failure', () async {
    final cubit = _catalog(FakeRepository([], fail: true));
    await cubit.load();

    expect(cubit.state, isA<CatalogError>());
    expect((cubit.state as CatalogError).message, const NetworkFailure().message);
  });
}
