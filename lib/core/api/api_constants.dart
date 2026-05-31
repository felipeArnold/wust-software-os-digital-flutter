abstract final class ApiConstants {
  static const String baseUrl = 'https://wust.test/api/v1/app';
  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 30);

  static const String register = '/register';
  static const String login = '/login';
  static const String clients = '/clients';
  static const String vehicles = '/vehicles';
  static const String products = '/products';
  static const String services = '/services';
  static const String orders = '/orders';
}
