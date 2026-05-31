import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wust_os_digital/core/fakes/fake_auth_notifier.dart';
import 'package:wust_os_digital/core/fakes/fake_responses.dart';
import 'package:wust_os_digital/features/auth/presentation/providers/auth_provider.dart';
import 'package:wust_os_digital/features/catalog/domain/entities/product_entity.dart';
import 'package:wust_os_digital/features/catalog/domain/entities/service_entity.dart';
import 'package:wust_os_digital/features/catalog/presentation/providers/catalog_provider.dart';
import 'package:wust_os_digital/features/clients/domain/entities/person_entity.dart';
import 'package:wust_os_digital/features/clients/presentation/providers/client_provider.dart';
import 'package:wust_os_digital/features/service_order/domain/entities/service_order_entity.dart';
import 'package:wust_os_digital/features/service_order/presentation/providers/service_order_provider.dart';
import 'package:wust_os_digital/features/vehicles/domain/entities/vehicle_entity.dart';
import 'package:wust_os_digital/features/vehicles/presentation/providers/vehicle_provider.dart';

abstract final class FakeProviders {
  static List<Override> get overrides => [
        authNotifierProvider.overrideWith(FakeAuthNotifier.new),
        recentOrdersProvider.overrideWith((ref) async => _fakeOrders),
        orderDetailProvider.overrideWith((ref, id) async {
          return _fakeOrders.firstWhere((o) => o.id == id, orElse: () => _fakeOrders.first);
        }),
        orderPdfUrlProvider.overrideWith((ref, id) async => 'https://wustsoftware.com.br/os/exemplo-$id.pdf'),
        clientSearchProvider.overrideWith((ref, query) async {
          final all = _fakeClients;
          if (query.isEmpty) return all;
          final q = query.toLowerCase();
          return all.where((c) => c.fullName.toLowerCase().contains(q) || (c.document?.contains(q) ?? false)).toList();
        }),
        vehiclesByPersonProvider.overrideWith((ref, personId) async {
          return _fakeVehicles.where((v) => v.id <= 2 || personId == 1).toList();
        }),
        productsProvider.overrideWith((ref, search) async {
          if (search.isEmpty) return _fakeProducts;
          final q = search.toLowerCase();
          return _fakeProducts.where((p) => p.name.toLowerCase().contains(q)).toList();
        }),
        servicesProvider.overrideWith((ref, search) async {
          if (search.isEmpty) return _fakeServices;
          final q = search.toLowerCase();
          return _fakeServices.where((s) => s.name.toLowerCase().contains(q)).toList();
        }),
      ];

  static final List<ServiceOrderEntity> _fakeOrders = FakeResponses.ordersList
      .map((j) => ServiceOrderEntity.fromJson(j))
      .toList();

  static final List<PersonEntity> _fakeClients =
      (FakeResponses.clientsList['data'] as List)
          .map((j) => PersonEntity.fromJson(j as Map<String, dynamic>))
          .toList();

  static final List<VehicleEntity> _fakeVehicles =
      (FakeResponses.vehiclesList['data'] as List)
          .map((j) => VehicleEntity.fromJson(j as Map<String, dynamic>))
          .toList();

  static final List<ProductEntity> _fakeProducts =
      (FakeResponses.productsList['data'] as List)
          .map((j) => ProductEntity.fromJson(j as Map<String, dynamic>))
          .toList();

  static final List<ServiceEntity> _fakeServices =
      (FakeResponses.servicesList['data'] as List)
          .map((j) => ServiceEntity.fromJson(j as Map<String, dynamic>))
          .toList();
}
