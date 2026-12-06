import '../../core/error/exceptions.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_config.dart';
import '../models/home_feed_model.dart';
import '../models/product_details_model.dart';

/// Sursa de date de la distanță: vorbește direct cu API-ul.
/// Întoarce modele (DTO) și aruncă excepții tehnice.
abstract interface class StoreRemoteDataSource {
  Future<HomeFeedModel> fetchFeed();
  Future<ProductDetailsModel> fetchDetails();
}

class StoreRemoteDataSourceImpl implements StoreRemoteDataSource {
  final ApiClient _client;
  const StoreRemoteDataSourceImpl(this._client);

  @override
  Future<HomeFeedModel> fetchFeed() async {
    final json = await _client.getJson(ApiConfig.feed);
    return _parse(() => HomeFeedModel.fromJson(json));
  }

  @override
  Future<ProductDetailsModel> fetchDetails() async {
    final json = await _client.getJson(ApiConfig.feedDetails);
    return _parse(() => ProductDetailsModel.fromResponse(json));
  }

  /// Dacă JSON-ul nu are forma așteptată (lipsește un câmp, tip greșit),
  /// fromJson aruncă TypeError — îl transformăm în ParsingException.
  T _parse<T>(T Function() parse) {
    try {
      return parse();
    } on TypeError catch (e) {
      throw ParsingException(e.toString());
    }
  }
}
