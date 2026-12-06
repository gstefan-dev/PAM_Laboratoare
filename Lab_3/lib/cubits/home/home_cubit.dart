import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/store_repository.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final StoreRepository _repository;

  HomeCubit(this._repository) : super(const HomeLoading());

  Future<void> load() async {
    emit(const HomeLoading());
    try {
      final data = await _repository.getHome();
      if (isClosed) return;
      if (data.isEmpty) {
        emit(const HomeEmpty());
        return;
      }
      final selected = data.categories.where((c) => c.selected).firstOrNull ??
          data.categories.firstOrNull;
      emit(HomeSuccess(data, selectedCategoryId: selected?.id ?? ''));
    } catch (e) {
      if (!isClosed) emit(HomeError('Nu am putut încărca datele: $e'));
    }
  }

  void selectCategory(String id) {
    final current = state;
    if (current is HomeSuccess) {
      emit(current.copyWith(selectedCategoryId: id));
    }
  }
}
