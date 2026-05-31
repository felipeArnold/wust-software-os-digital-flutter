import 'package:dio/dio.dart';
import 'package:wust_os_digital/core/storage/secure_storage.dart';

class AuthInterceptor extends Interceptor {
  const AuthInterceptor(this._storage);

  final SecureStorage _storage;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _storage.getToken();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }
}
