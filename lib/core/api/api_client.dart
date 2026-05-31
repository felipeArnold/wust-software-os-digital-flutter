import 'package:dio/dio.dart';
import 'package:wust_os_digital/core/api/api_constants.dart';
import 'package:wust_os_digital/core/api/interceptors/auth_interceptor.dart';
import 'package:wust_os_digital/core/api/interceptors/error_interceptor.dart';
import 'package:wust_os_digital/core/fakes/fake_interceptor.dart';
import 'package:wust_os_digital/core/storage/secure_storage.dart';

const bool kFakeMode = true;

Dio buildDio({
  required SecureStorage storage,
  required void Function(int balance) onInsufficientCredits,
  required void Function() onUnauthorized,
}) {
  final dio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: ApiConstants.connectTimeout,
      receiveTimeout: ApiConstants.receiveTimeout,
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
    ),
  );

  if (kFakeMode) {
    dio.interceptors.add(FakeInterceptor());
    return dio;
  }

  dio.interceptors.addAll([
    AuthInterceptor(storage),
    ErrorInterceptor(
      onInsufficientCredits: onInsufficientCredits,
      onUnauthorized: onUnauthorized,
    ),
  ]);

  return dio;
}
