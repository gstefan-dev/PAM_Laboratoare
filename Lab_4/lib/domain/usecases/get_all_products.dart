import '../entities/product.dart';
import '../repositories/store_repository.dart';

/// Use case: „vreau toate produsele” (pentru catalog).
class GetAllProducts {
  final StoreRepository _repository;
  const GetAllProducts(this._repository);

  Future<List<Product>> call({bool forceRefresh = false}) =>
      _repository.getAllProducts(forceRefresh: forceRefresh);
}
