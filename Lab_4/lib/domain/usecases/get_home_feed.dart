import '../entities/home_feed.dart';
import '../repositories/store_repository.dart';

/// Use case: „vreau datele pentru ecranul principal”.
class GetHomeFeed {
  final StoreRepository _repository;
  const GetHomeFeed(this._repository);

  /// `call` permite folosirea ca funcție: `await getHomeFeed()`.
  Future<HomeFeed> call({bool forceRefresh = false}) =>
      _repository.getHomeFeed(forceRefresh: forceRefresh);
}
