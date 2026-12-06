import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/error/failures.dart';
import '../../../domain/usecases/get_home_feed.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final GetHomeFeed _getHomeFeed;

  HomeCubit(this._getHomeFeed) : super(const HomeLoading());

  /// Cere datele de la API: Loading -> Success / Empty / Error.
  Future<void> load({bool forceRefresh = false}) async {
    emit(const HomeLoading());
    try {
      final feed = await _getHomeFeed(forceRefresh: forceRefresh);
      if (isClosed) return;
      if (feed.isEmpty) {
        emit(const HomeEmpty());
        return;
      }
      final selected = feed.categories.where((c) => c.selected).firstOrNull ??
          feed.categories.firstOrNull;
      emit(HomeSuccess(feed, selectedCategoryId: selected?.id ?? ''));
    } on Failure catch (f) {
      if (!isClosed) emit(HomeError(f.message));
    } catch (_) {
      if (!isClosed) emit(const HomeError('A apărut o eroare neașteptată.'));
    }
  }

  void selectCategory(String id) {
    final current = state;
    if (current is HomeSuccess) {
      emit(current.copyWith(selectedCategoryId: id));
    }
  }
}
