import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../error/exceptions.dart';
import 'api_config.dart';

/// Învelitoare peste pachetul `http`: face cererea, verifică răspunsul,
/// decodează JSON-ul și transformă orice problemă într-o excepție clară.
class ApiClient {
  final http.Client _client;
  final String baseUrl;

  ApiClient({http.Client? client, this.baseUrl = ApiConfig.baseUrl})
      : _client = client ?? http.Client();

  /// GET → `Map` din JSON.
  Future<Map<String, dynamic>> getJson(String path) async {
    final uri = Uri.parse('$baseUrl$path');

    final http.Response response;
    try {
      response = await _client
          .get(uri, headers: {'Accept': 'application/json'})
          .timeout(ApiConfig.timeout);
    } on TimeoutException {
      throw const NetworkException('Serverul nu a răspuns la timp');
    } on http.ClientException catch (e) {
      throw NetworkException(e.message);
    }

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw ServerException(response.statusCode);
    }

    try {
      // utf8.decode: ca diacriticele/simbolurile să apară corect
      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is! Map<String, dynamic>) {
        throw const ParsingException('Răspunsul nu este un obiect JSON');
      }
      return decoded;
    } on FormatException catch (e) {
      throw ParsingException(e.message);
    }
  }

  void close() => _client.close();
}
