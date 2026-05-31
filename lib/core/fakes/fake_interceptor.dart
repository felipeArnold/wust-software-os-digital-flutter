import 'package:dio/dio.dart';
import 'package:wust_os_digital/core/fakes/fake_responses.dart';

class FakeInterceptor extends Interceptor {
  int _nextOrderId = 4;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final path = options.path;
    final method = options.method.toUpperCase();

    Response<dynamic>? fakeResponse;

    if (path.endsWith('/login') && method == 'POST') {
      fakeResponse = _ok(options, FakeResponses.loginSuccess);
    } else if (path.endsWith('/register') && method == 'POST') {
      fakeResponse = _ok(options, FakeResponses.loginSuccess, status: 201);
    } else if (path.endsWith('/clients') && method == 'GET') {
      fakeResponse = _ok(options, FakeResponses.clientsList);
    } else if (path.endsWith('/clients') && method == 'POST') {
      final body = options.data as Map<String, dynamic>? ?? {};
      fakeResponse = _ok(options, {
        'id': 99,
        'name': body['name'] ?? 'Novo',
        'surname': body['surname'],
        'document': body['document'],
        'phone': body['phone'],
        'email': body['email'],
      }, status: 201);
    } else if (path.endsWith('/vehicles') && method == 'GET') {
      fakeResponse = _ok(options, FakeResponses.vehiclesList);
    } else if (path.endsWith('/vehicles') && method == 'POST') {
      final body = options.data as Map<String, dynamic>? ?? {};
      fakeResponse = _ok(options, {
        'id': 99,
        'person_id': body['person_id'],
        'plate': body['plate'] ?? 'NEW-0000',
        'brand': body['brand'],
        'model': body['model'],
        'year': body['year'],
        'color': body['color'],
        'type': body['type'],
      }, status: 201);
    } else if (path.endsWith('/products') && method == 'GET') {
      fakeResponse = _ok(options, FakeResponses.productsList);
    } else if (path.endsWith('/services') && method == 'GET') {
      fakeResponse = _ok(options, FakeResponses.servicesList);
    } else if (path.endsWith('/orders') && method == 'GET') {
      fakeResponse = _ok(options, {'data': FakeResponses.ordersList});
    } else if (path.endsWith('/orders') && method == 'POST') {
      fakeResponse = _ok(options, FakeResponses.orderCreated(_nextOrderId++), status: 201);
    } else if (path.contains('/orders/') && path.endsWith('/pdf')) {
      fakeResponse = _ok(options, FakeResponses.pdfResponse);
    } else if (RegExp(r'/orders/\d+$').hasMatch(path) && method == 'GET') {
      final id = int.tryParse(path.split('/').last) ?? 1;
      final order = FakeResponses.ordersList.firstWhere(
        (o) => o['id'] == id,
        orElse: () => FakeResponses.ordersList.first,
      );
      fakeResponse = _ok(options, order);
    }

    if (fakeResponse != null) {
      handler.resolve(fakeResponse);
    } else {
      handler.next(options);
    }
  }

  Response<dynamic> _ok(RequestOptions options, dynamic data, {int status = 200}) {
    return Response(requestOptions: options, statusCode: status, data: data);
  }
}
