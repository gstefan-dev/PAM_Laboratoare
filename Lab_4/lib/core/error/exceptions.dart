
class NetworkException implements Exception {
  final String message;
  const NetworkException(this.message);
  @override
  String toString() => 'NetworkException: $message';
}

class ServerException implements Exception {
  final int statusCode;
  const ServerException(this.statusCode);
  @override
  String toString() => 'ServerException: HTTP $statusCode';
}

class ParsingException implements Exception {
  final String message;
  const ParsingException(this.message);
  @override
  String toString() => 'ParsingException: $message';
}
