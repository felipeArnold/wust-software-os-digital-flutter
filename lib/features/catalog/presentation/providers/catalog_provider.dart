import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wust_os_digital/core/api/api_constants.dart';
import 'package:wust_os_digital/features/auth/presentation/providers/auth_provider.dart';
import 'package:wust_os_digital/features/catalog/domain/entities/product_entity.dart';
import 'package:wust_os_digital/features/catalog/domain/entities/service_entity.dart';

final productsProvider = FutureProvider.family<List<ProductEntity>, String>((ref, search) async {
  final dio = ref.watch(dioProvider);
  final response = await dio.get(
    ApiConstants.products,
    queryParameters: search.isNotEmpty ? {'search': search} : null,
  );
  final data = (response.data as Map<String, dynamic>)['data'] as List;
  return data.map((e) => ProductEntity.fromJson(e as Map<String, dynamic>)).toList();
});

final servicesProvider = FutureProvider.family<List<ServiceEntity>, String>((ref, search) async {
  final dio = ref.watch(dioProvider);
  final response = await dio.get(
    ApiConstants.services,
    queryParameters: search.isNotEmpty ? {'search': search} : null,
  );
  final data = (response.data as Map<String, dynamic>)['data'] as List;
  return data.map((e) => ServiceEntity.fromJson(e as Map<String, dynamic>)).toList();
});
