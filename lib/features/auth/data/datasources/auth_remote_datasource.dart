import 'package:dio/dio.dart';
import 'package:wust_os_digital/core/api/api_constants.dart';
import 'package:wust_os_digital/features/auth/data/models/login_response_model.dart';

class AuthRemoteDatasource {
  const AuthRemoteDatasource(this._dio);

  final Dio _dio;

  Future<LoginResponseModel> login({
    required String email,
    required String password,
  }) async {
    final response = await _dio.post(
      ApiConstants.login,
      data: {'email': email, 'password': password},
    );
    return LoginResponseModel.fromJson(response.data as Map<String, dynamic>);
  }

  Future<LoginResponseModel> register({
    required String name,
    required String workshopName,
    required String email,
    required String password,
    required String passwordConfirmation,
    required String country,
    required String currency,
    required String timezone,
  }) async {
    final response = await _dio.post(
      ApiConstants.register,
      data: {
        'name': name,
        'workshop_name': workshopName,
        'email': email,
        'password': password,
        'password_confirmation': passwordConfirmation,
        'country': country,
        'currency': currency,
        'timezone': timezone,
      },
    );
    return LoginResponseModel.fromJson(response.data as Map<String, dynamic>);
  }
}
