import 'package:dio/dio.dart';
import 'package:wust_os_digital/core/errors/app_exception.dart';

class ErrorInterceptor extends Interceptor {
  const ErrorInterceptor({required this.onInsufficientCredits, required this.onUnauthorized});

  final void Function(int balance) onInsufficientCredits;
  final void Function() onUnauthorized;

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final statusCode = err.response?.statusCode;

    switch (statusCode) {
      case 401:
        onUnauthorized();
        handler.reject(
          DioException(
            requestOptions: err.requestOptions,
            error: const UnauthorizedException(),
          ),
        );
      case 402:
        final balance = (err.response?.data as Map<String, dynamic>?)?['credit_balance'] as int? ?? 0;
        onInsufficientCredits(balance);
        handler.reject(
          DioException(
            requestOptions: err.requestOptions,
            error: InsufficientCreditsException(
              (err.response?.data as Map<String, dynamic>?)?['message'] as String? ?? '',
              balance,
            ),
          ),
        );
      case 404:
        handler.reject(
          DioException(requestOptions: err.requestOptions, error: const NotFoundException()),
        );
      case 422:
        final data = err.response?.data as Map<String, dynamic>?;
        final rawErrors = data?['errors'] as Map<String, dynamic>?;
        final errors = rawErrors?.map(
          (key, value) => MapEntry(key, List<String>.from(value as List)),
        );
        handler.reject(
          DioException(
            requestOptions: err.requestOptions,
            error: ValidationException(
              data?['message'] as String? ?? '',
              errors ?? {},
            ),
          ),
        );
      case null when err.type == DioExceptionType.connectionError ||
          err.type == DioExceptionType.connectionTimeout:
        handler.reject(
          DioException(requestOptions: err.requestOptions, error: const NetworkException()),
        );
      default:
        handler.reject(
          DioException(requestOptions: err.requestOptions, error: const ServerException()),
        );
    }
  }
}
