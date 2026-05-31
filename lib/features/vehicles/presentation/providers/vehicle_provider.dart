import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wust_os_digital/core/api/api_constants.dart';
import 'package:wust_os_digital/features/auth/presentation/providers/auth_provider.dart';
import 'package:wust_os_digital/features/vehicles/domain/entities/vehicle_entity.dart';

final vehiclesByPersonProvider = FutureProvider.family<List<VehicleEntity>, int>((ref, personId) async {
  final dio = ref.watch(dioProvider);
  final response = await dio.get(ApiConstants.vehicles, queryParameters: {'person_id': personId});
  final data = (response.data as Map<String, dynamic>)['data'] as List;
  return data.map((e) => VehicleEntity.fromJson(e as Map<String, dynamic>)).toList();
});

final createVehicleProvider = AsyncNotifierProvider<CreateVehicleNotifier, VehicleEntity?>(
  CreateVehicleNotifier.new,
);

class CreateVehicleNotifier extends AsyncNotifier<VehicleEntity?> {
  @override
  Future<VehicleEntity?> build() async => null;

  Future<VehicleEntity> create({
    required int personId,
    required String plate,
    String? brand,
    String? model,
    int? year,
    String? color,
    String? type,
  }) async {
    state = const AsyncLoading();
    final dio = ref.read(dioProvider);
    final response = await dio.post(ApiConstants.vehicles, data: {
      'person_id': personId,
      'plate': plate,
      'brand': ?brand,
      'model': ?model,
      'year': ?year,
      'color': ?color,
      'type': ?type,
    });
    final vehicle = VehicleEntity.fromJson(response.data as Map<String, dynamic>);
    state = AsyncData(vehicle);
    return vehicle;
  }
}
