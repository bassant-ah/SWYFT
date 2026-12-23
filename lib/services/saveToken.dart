import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TokenStorage {
  static const _storage = FlutterSecureStorage();
  static const _tokenKey = 'auth_token';
  static const _roleKey = 'user_role';

  static Future<void> save({
    required String token,
    required String role,
  }) async {
    await _storage.write(key: _tokenKey, value: token);
    await _storage.write(key: _roleKey, value: role);
  }

  static Future<String?> getToken() => _storage.read(key: _tokenKey);

  static Future<String?> getRole() => _storage.read(key: _roleKey);

  static Future<void> clear() async {
    await _storage.deleteAll();
  }
}
