import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/store_repository.dart';

class FavoritesCubit extends Cubit<Set<String>> {
  final StoreRepository _repository;

  FavoritesCubit(this._repository) : super(const {});

  Future<void> load() async {
    try {
      final ids = await _repository.getInitialFavorites();
      if (!isClosed) emit(ids);
    } catch (_) {

    }
  }

  bool isFavorite(String id) => state.contains(id);

  void toggle(String id) {
    final updated = Set<String>.from(state);
    if (!updated.remove(id)) updated.add(id);
    emit(updated);
  }
}
