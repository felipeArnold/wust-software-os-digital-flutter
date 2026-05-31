import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  const SecureStorage(this._storage);

  final FlutterSecureStorage _storage;

  static const _keyToken = 'auth_token';
  static const _keyCountry = 'tenant_country';
  static const _keyLocale = 'tenant_locale';
  static const _keyCurrency = 'tenant_currency';
  static const _keyTimezone = 'tenant_timezone';

  Future<void> saveToken(String token) => _storage.write(key: _keyToken, value: token);
  Future<String?> getToken() => _storage.read(key: _keyToken);
  Future<void> deleteToken() => _storage.delete(key: _keyToken);

  Future<void> saveTenantSettings({
    required String country,
    required String locale,
    required String currency,
    required String timezone,
  }) async {
    await Future.wait([
      _storage.write(key: _keyCountry, value: country),
      _storage.write(key: _keyLocale, value: locale),
      _storage.write(key: _keyCurrency, value: currency),
      _storage.write(key: _keyTimezone, value: timezone),
    ]);
  }

  Future<Map<String, String?>> getTenantSettings() async {
    final results = await Future.wait([
      _storage.read(key: _keyCountry),
      _storage.read(key: _keyLocale),
      _storage.read(key: _keyCurrency),
      _storage.read(key: _keyTimezone),
    ]);
    return {
      'country': results[0],
      'locale': results[1],
      'currency': results[2],
      'timezone': results[3],
    };
  }

  Future<void> clearAll() => _storage.deleteAll();
}
