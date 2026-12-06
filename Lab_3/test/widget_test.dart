import 'package:flutter_test/flutter_test.dart';
import 'package:lab2/cubits/catalog/catalog_cubit.dart';
import 'package:lab2/cubits/catalog/catalog_state.dart';
import 'package:lab2/cubits/favorites/favorites_cubit.dart';
import 'package:lab2/data/store_repository.dart';
import 'package:lab2/models/product.dart';

/// Repository fals: date fixe, fără JSON și fără așteptare.
class FakeRepository extends StoreRepository {
  final List<Product> products;
  FakeRepository(this.products);

  @override
  Future<List<Product>> getAllProducts() async => products;

  @override
  Future<Set<String>> getInitialFavorites() async => {};
}

Product _p(String id, String name, double price) =>
    Product(id: id, name: name, price: price, currency: 'USD', imageUrl: '');

void main() {
  final repo = FakeRepository([
    _p('1', 'Turtleneck Sweater', 39.99),
    _p('2', 'Long Sleeve Dress', 45),
    _p('3', 'Sportwear Set', 80),
  ]);

  test('căutarea filtrează după nume', () async {
    final cubit = CatalogCubit(repo, FavoritesCubit(repo));
    await cubit.load();

    cubit.search('dress');
    final state = cubit.state as CatalogSuccess;
    expect(state.products.map((p) => p.name), ['Long Sleeve Dress']);
  });

  test('sortarea după preț descrescător', () async {
    final cubit = CatalogCubit(repo, FavoritesCubit(repo));
    await cubit.load();

    cubit.setSort(CatalogSort.priceDesc);
    final state = cubit.state as CatalogSuccess;
    expect(state.products.first.name, 'Sportwear Set');
  });

  test('fără rezultate -> CatalogEmpty', () async {
    final cubit = CatalogCubit(repo, FavoritesCubit(repo));
    await cubit.load();

    cubit.search('xyz');
    expect(cubit.state, isA<CatalogEmpty>());
  });

  test('filtrul Favorites arată doar favoritele', () async {
    final favorites = FavoritesCubit(repo);
    final cubit = CatalogCubit(repo, favorites);
    await cubit.load();

    favorites.toggle('3');
    cubit.setFilter(CatalogFilter.favorites);
    final state = cubit.state as CatalogSuccess;
    expect(state.products.map((p) => p.id), ['3']);
  });
}
