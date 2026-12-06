import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecases/get_initial_favorites.dart';

/// Starea = mulțimea id-urilor de produse favorite.
/// E globală: o folosesc Home, Catalog și pagina de detalii.
class FavoritesCubit extends Cubit<Set<String>> {
  final GetInitialFavorites _getInitialFavorites;

  FavoritesCubit(this._getInitialFavorites) : super(const {});

  /// Favoritele inițiale vin de la server (actions.isFavorite).
  Future<void> load() async {
    try {
      final ids = await _getInitialFavorites();
      // păstrăm și ce a marcat utilizatorul cât se încărca
      if (!isClosed) emit({...state, ...ids});
    } catch (_) {
      // fără internet: rămânem cu favoritele locale
    }
  }

  bool isFavorite(String id) => state.contains(id);

  void toggle(String id) {
    final updated = Set<String>.from(state);
    if (!updated.remove(id)) updated.add(id);
    emit(updated); // set nou -> UI-ul se redesenează
  }
}
