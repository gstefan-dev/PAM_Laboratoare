import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/store_repository.dart';
import 'product_details_state.dart';

class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  final StoreRepository _repository;
  final String productId;

  ProductDetailsCubit(this._repository, this.productId)
      : super(const ProductDetailsLoading());

  Future<void> load() async {
    emit(const ProductDetailsLoading());
    try {
      final details = await _repository.getProductDetails(productId);
      if (isClosed) return;
      emit(ProductDetailsSuccess(
        details,
        selectedColorId: details.selectedColor,
        selectedSize: details.selectedSize,
      ));
    } catch (e) {
      if (!isClosed) emit(ProductDetailsError('Nu am putut încărca produsul: $e'));
    }
  }

  void selectColor(String id) => _update((s) => s.copyWith(selectedColorId: id));

  void selectSize(String size) => _update((s) {
        if (!s.details.isSizeAvailable(size)) return s;
        return s.copyWith(selectedSize: size);
      });

  void toggleDescription() =>
      _update((s) => s.copyWith(descriptionExpanded: !s.descriptionExpanded));

  void _update(ProductDetailsSuccess Function(ProductDetailsSuccess) change) {
    final current = state;
    if (current is ProductDetailsSuccess) emit(change(current));
  }
}
