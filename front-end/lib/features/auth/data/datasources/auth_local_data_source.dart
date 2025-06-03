import 'package:project_1_eventsphere/core/config/injection_container.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/error/exceptions.dart';

abstract class AuthLocalDataSource {
  /// Returns the cached [token] that was saved during the last login.
  /// 
  /// Throw a [CacheException] if no token is found.
  Future<String?> getToken();

  /// Checks if a [token] is cached.
  /// 
  /// Returns `true` if a token exists, otherwise `false`.
  Future<bool> checkToken();
  
  /// Delete the cached [token].
  Future<void> deleteToken();
  
  /// Saves the given [token] to local storage.
  Future<void> saveToken(String token);
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final SharedPreferences prefs = getIt.get<SharedPreferences>();
  static const String _tokenKey = 'token';

  @override
  Future<String?> getToken() async {
    final String? token = prefs.getString(_tokenKey);
    if (token != null) {
      return token;
    } else {
      throw CacheException(message: 'There is no token to cache');
    }
  }

  @override
  Future<bool> checkToken() async {
    final String? token = prefs.getString(_tokenKey);
    return token != null && token.isNotEmpty;
  }

  @override
  Future<void> deleteToken() async {
    await prefs.remove(_tokenKey);
  }

  @override
  Future<void> saveToken(String token) async {
    await prefs.setString(_tokenKey, token);
  }
}
