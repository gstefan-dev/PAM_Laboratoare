import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/store_repository.dart';
import '../../models/product.dart';
import '../favorites/favorites_cubit.dart';
import 'catalog_state.dart';

class CatalogCubit extends Cubit<CatalogState> {
  final StoreRepository _repository;
  final FavoritesCubit _favorites;
  late final StreamSubscription<Set<String>> _favoritesSub;

  List<Product> _all = [];
  CatalogQuery _query = const CatalogQuery();
  bool _loaded = false;

  CatalogCubit(this._repository, this._favorites) : super(const CatalogLoading()) {
    _favoritesSub = _favorites.stream.listen((_) {
      if (_loaded) _apply();
    });
  }

  Future<void> load() async {
    emit(const CatalogLoading());
    try {
      _all = await _repository.getAllProducts();
      if (isClosed) return;
      _loaded = true;
      _apply();
    } catch (e) {
      if (!isClosed) emit(CatalogError('Nu am putut încărca produsele: $e'));
    }
  }

  void search(String text) {
    _query = _query.copyWith(search: text);
    _apply();
  }

  void setFilter(CatalogFilter filter) {
    _query = _query.copyWith(filter: filter);
    _apply();
  }

  void setSort(CatalogSort sort) {
    _query = _query.copyWith(sort: sort);
    _apply();
  }

  void _apply() {
    final text = _query.search.trim().toLowerCase();

    final result = _all.where((p) {
      final matchesSearch = p.name.toLowerCase().contains(text);
      final matchesFilter = switch (_query.filter) {
        CatalogFilter.all => true,
        CatalogFilter.favorites => _favorites.isFavorite(p.id),
        CatalogFilter.under40 => p.price < 40,
        CatalogFilter.over40 => p.price >= 40,
      };
      return matchesSearch && matchesFilter;
    }).toList();

    switch (_query.sort) {
      case CatalogSort.priceAsc:
        result.sort((a, b) => a.price.compareTo(b.price));
      case CatalogSort.priceDesc:
        result.sort((a, b) => b.price.compareTo(a.price));
      case CatalogSort.nameAsc:
        result.sort((a, b) => a.name.compareTo(b.name));
      case CatalogSort.none:
        break;
    }

    emit(result.isEmpty ? CatalogEmpty(_query) : CatalogSuccess(result, _query));
  }

  @override
  Future<void> close() {
    _favoritesSub.cancel();
    return super.close();
  }
}
