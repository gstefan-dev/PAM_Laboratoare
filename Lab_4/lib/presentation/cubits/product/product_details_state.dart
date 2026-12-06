import '../../../domain/entities/product_details.dart';

sealed class ProductDetailsState {
  const ProductDetailsState();
}

class ProductDetailsLoading extends ProductDetailsState {
  const ProductDetailsLoading();
}

class ProductDetailsSuccess extends ProductDetailsState {
  final ProductDetails details;
  final String? selectedColorId;
  final String? selectedSize;
  final bool descriptionExpanded;

  const ProductDetailsSuccess(
    this.details, {
    this.selectedColorId,
    this.selectedSize,
    this.descriptionExpanded = false,
  });

  ProductDetailsSuccess copyWith({
    String? selectedColorId,
    String? selectedSize,
    bool? descriptionExpanded,
  }) =>
      ProductDetailsSuccess(
        details,
        selectedColorId: selectedColorId ?? this.selectedColorId,
        selectedSize: selectedSize ?? this.selectedSize,
        descriptionExpanded: descriptionExpanded ?? this.descriptionExpanded,
      );
}

class ProductDetailsError extends ProductDetailsState {
  final String message;
  const ProductDetailsError(this.message);
}
