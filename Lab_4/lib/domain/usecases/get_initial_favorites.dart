import '../repositories/store_repository.dart';

/// Use case: „ce produse sunt deja favorite pe server”.
class GetInitialFavorites {
  final StoreRepository _repository;
  const GetInitialFavorites(this._repository);

  Future<Set<String>> call() => _repository.getInitialFavorites();
}
