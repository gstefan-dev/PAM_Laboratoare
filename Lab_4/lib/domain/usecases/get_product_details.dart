import '../entities/product_details.dart';
import '../repositories/store_repository.dart';

/// Use case: „vreau detaliile produsului cu id-ul X”.
class GetProductDetails {
  final StoreRepository _repository;
  const GetProductDetails(this._repository);

  Future<ProductDetails> call(String productId) =>
      _repository.getProductDetails(productId);
}
