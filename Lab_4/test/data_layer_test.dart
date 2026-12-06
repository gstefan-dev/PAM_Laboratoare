import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lab2/core/error/exceptions.dart';
import 'package:lab2/core/error/failures.dart';
import 'package:lab2/core/network/api_client.dart';
import 'package:lab2/data/datasources/store_remote_data_source.dart';
import 'package:lab2/data/models/product_model.dart';
import 'package:lab2/data/repositories/store_repository_impl.dart';

/// Un răspuns /feed minimal, cu aceeași formă ca cel real.
final _feedJson = {
  'storeName': 'GemStore',
  'categories': [
    {'id': 'women', 'name': 'Women', 'selected': true, 'iconUrl': ''},
  ],
  'heroBanner': {
    'id': 'h1',
    'title': 'Autumn Collection 2021',
    'imageUrl': 'https://x/banner.jpg',
    'action': 'View collection',
    'slides': 3,
    'activeSlide': 0,
  },
  'featureProducts': [
    {'id': 'p001', 'name': 'Turtleneck Sweater', 'price': 39.99, 'currency': 'USD', 'imageUrl': ''},
  ],
  'newCollection': {'label': 'NEW COLLECTION', 'title': 'HANG OUT & PARTY', 'imageUrl': ''},
  'recommended': [],
  'topCollections': [],
  'categoryPromos': [
    {'id': 'cp001', 'category': 'T-Shirts', 'title': 'The Office Life', 'imageUrl': ''},
  ],
};

/// API fals: răspunde la /feed cu [_feedJson] sau cu [status]/[body] dați.
ApiClient _client({int status = 200, String? body}) => ApiClient(
      baseUrl: 'https://test',
      client: MockClient((request) async {
        expect(request.method, 'GET');
        return http.Response(body ?? jsonEncode(_feedJson), status);
      }),
    );

void main() {
  group('JSON serialization', () {
    test('ProductModel: fromJson -> toJson dă același JSON', () {
      final json = {
        'id': 'p003',
        'name': 'Sportwear Set',
        'price': 80.0,
        'currency': 'USD',
        'imageUrl': 'https://x/p.jpg',
      };
      expect(ProductModel.fromJson(json).toJson(), json);
    });

    test('ProductModel: price întreg (80) devine double', () {
      final model = ProductModel.fromJson(
          {'id': '1', 'name': 'A', 'price': 80, 'currency': 'USD', 'imageUrl': ''});
      expect(model.price, 80.0);
      expect(model.toEntity().priceText, '\$ 80.00');
    });
  });

  group('RemoteDataSource', () {
    test('200 -> HomeFeedModel parsat corect', () async {
      final feed = await StoreRemoteDataSourceImpl(_client()).fetchFeed();
      expect(feed.storeName, 'GemStore');
      expect(feed.featureProducts.single.name, 'Turtleneck Sweater');
      expect(feed.categoryPromos.single.label, 'T-Shirts'); // vine din "category"
    });

    test('500 -> ServerException', () {
      expect(
        StoreRemoteDataSourceImpl(_client(status: 500, body: 'err')).fetchFeed(),
        throwsA(isA<ServerException>()),
      );
    });

    test('JSON invalid -> ParsingException', () {
      expect(
        StoreRemoteDataSourceImpl(_client(body: 'nu e json')).fetchFeed(),
        throwsA(isA<ParsingException>()),
      );
    });

    test('lipsește un câmp obligatoriu -> ParsingException', () {
      expect(
        StoreRemoteDataSourceImpl(_client(body: '{"storeName": 1}')).fetchFeed(),
        throwsA(isA<ParsingException>()),
      );
    });
  });

  group('Repository', () {
    test('model -> entitate', () async {
      final repo = StoreRepositoryImpl(StoreRemoteDataSourceImpl(_client()));
      final feed = await repo.getHomeFeed();
      expect(feed.heroBanner.title, 'Autumn Collection 2021');
    });

    test('ServerException -> ServerFailure', () {
      final repo = StoreRepositoryImpl(
          StoreRemoteDataSourceImpl(_client(status: 404, body: 'not found')));
      expect(repo.getHomeFeed(), throwsA(isA<ServerFailure>()));
    });
  });
}
