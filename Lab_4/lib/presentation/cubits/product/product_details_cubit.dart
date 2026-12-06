import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/error/failures.dart';
import '../../../domain/usecases/get_product_details.dart';
import 'product_details_state.dart';

class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  final GetProductDetails _getProductDetails;
  final String productId;

  ProductDetailsCubit(this._getProductDetails, this.productId)
      : super(const ProductDetailsLoading());

  Future<void> load() async {
    emit(const ProductDetailsLoading());
    try {
      final details = await _getProductDetails(productId);
      if (isClosed) return; // ecranul a fost închis între timp
      emit(ProductDetailsSuccess(
        details,
        selectedColorId: details.selectedColor,
        selectedSize: details.selectedSize,
      ));
    } on Failure catch (f) {
      if (!isClosed) emit(ProductDetailsError(f.message));
    } catch (_) {
      if (!isClosed) emit(const ProductDetailsError('A apărut o eroare neașteptată.'));
    }
  }

  void selectColor(String id) => _update((s) => s.copyWith(selectedColorId: id));

  void selectSize(String size) => _update((s) {
        // mărimile indisponibile nu se pot alege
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
