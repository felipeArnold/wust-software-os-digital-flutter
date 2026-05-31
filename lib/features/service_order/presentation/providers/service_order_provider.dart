import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wust_os_digital/core/api/api_constants.dart';
import 'package:wust_os_digital/features/auth/presentation/providers/auth_provider.dart';
import 'package:wust_os_digital/features/service_order/domain/entities/service_order_entity.dart';
import 'package:wust_os_digital/features/service_order/presentation/providers/wizard_provider.dart';

final recentOrdersProvider = FutureProvider<List<ServiceOrderEntity>>((ref) async {
  final dio = ref.watch(dioProvider);
  final response = await dio.get(ApiConstants.orders);
  final data = (response.data as Map<String, dynamic>)['data'] as List;
  return data.map((e) => ServiceOrderEntity.fromJson(e as Map<String, dynamic>)).toList();
});

final orderDetailProvider = FutureProvider.family<ServiceOrderEntity, int>((ref, id) async {
  final dio = ref.watch(dioProvider);
  final response = await dio.get('${ApiConstants.orders}/$id');
  return ServiceOrderEntity.fromJson(response.data as Map<String, dynamic>);
});

final orderPdfUrlProvider = FutureProvider.family<String, int>((ref, id) async {
  final dio = ref.watch(dioProvider);
  final response = await dio.get('${ApiConstants.orders}/$id/pdf');
  return (response.data as Map<String, dynamic>)['url'] as String;
});

final createServiceOrderProvider = AsyncNotifierProvider<CreateServiceOrderNotifier, ServiceOrderEntity?>(
  CreateServiceOrderNotifier.new,
);

class CreateServiceOrderNotifier extends AsyncNotifier<ServiceOrderEntity?> {
  @override
  Future<ServiceOrderEntity?> build() async => null;

  Future<ServiceOrderEntity> create({required WizardState wizard}) async {
    state = const AsyncLoading();
    final dio = ref.read(dioProvider);

    final formData = FormData.fromMap({
      'person_id': wizard.client!.id,
      if (wizard.vehicle != null) 'vehicle_id': wizard.vehicle!.id,
      if (wizard.description != null) 'description': wizard.description,
      'opening_date': DateTime.now().toIso8601String().split('T').first,
      'priority': wizard.priority,
      'products': wizard.products.map((p) => p.toJson()).toList(),
      'services': wizard.services.map((s) => s.toJson(isProduct: false)).toList(),
    });

    for (final (i, photo) in wizard.photos.indexed) {
      formData.files.add(MapEntry(
        'attachments[]',
        await MultipartFile.fromFile(photo.path, filename: 'photo_$i.jpg'),
      ));
    }

    final response = await dio.post(ApiConstants.orders, data: formData);
    final order = ServiceOrderEntity.fromJson(response.data as Map<String, dynamic>);

    state = AsyncData(order);
    return order;
  }
}
