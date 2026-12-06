import '../../../domain/entities/product.dart';

enum CatalogFilter { all, favorites, under40, over40 }

enum CatalogSort { none, priceAsc, priceDesc, nameAsc }

/// Ce a ales utilizatorul: text de căutare + filtru + sortare.
class CatalogQuery {
  final String search;
  final CatalogFilter filter;
  final CatalogSort sort;

  const CatalogQuery({
    this.search = '',
    this.filter = CatalogFilter.all,
    this.sort = CatalogSort.none,
  });

  CatalogQuery copyWith({String? search, CatalogFilter? filter, CatalogSort? sort}) =>
      CatalogQuery(
        search: search ?? this.search,
        filter: filter ?? this.filter,
        sort: sort ?? this.sort,
      );
}

sealed class CatalogState {
  final CatalogQuery query;
  const CatalogState(this.query);
}

class CatalogLoading extends CatalogState {
  const CatalogLoading() : super(const CatalogQuery());
}

class CatalogSuccess extends CatalogState {
  final List<Product> products;
  const CatalogSuccess(this.products, super.query);
}

/// Datele s-au încărcat, dar căutarea/filtrul nu a găsit nimic.
class CatalogEmpty extends CatalogState {
  const CatalogEmpty(super.query);
}

class CatalogError extends CatalogState {
  final String message;
  const CatalogError(this.message) : super(const CatalogQuery());
}
