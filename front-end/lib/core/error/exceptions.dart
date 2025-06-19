class ServerException implements Exception {
  String message;
  ServerException(String s, {required this.message});
}

class CacheException implements Exception {
  String message;
  CacheException({required this.message});
}
