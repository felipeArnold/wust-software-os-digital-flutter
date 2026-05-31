import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wust_os_digital/core/api/api_constants.dart';
import 'package:wust_os_digital/features/auth/presentation/providers/auth_provider.dart';
import 'package:wust_os_digital/features/clients/domain/entities/person_entity.dart';

final clientSearchProvider = FutureProvider.family<List<PersonEntity>, String>((ref, query) async {
  final dio = ref.watch(dioProvider);
  final response = await dio.get(
    ApiConstants.clients,
    queryParameters: query.isNotEmpty ? {'search': query} : null,
  );
  final data = (response.data as Map<String, dynamic>)['data'] as List;
  return data.map((e) => PersonEntity.fromJson(e as Map<String, dynamic>)).toList();
});

final createClientProvider = AsyncNotifierProvider<CreateClientNotifier, PersonEntity?>(
  CreateClientNotifier.new,
);

class CreateClientNotifier extends AsyncNotifier<PersonEntity?> {
  @override
  Future<PersonEntity?> build() async => null;

  Future<PersonEntity> create({
    required String name,
    String? surname,
    String? document,
    String? phone,
    String? email,
  }) async {
    state = const AsyncLoading();
    final dio = ref.read(dioProvider);
    final response = await dio.post(ApiConstants.clients, data: {
      'name': name,
      'surname': ?surname,
      'document': ?document,
      'phone': ?phone,
      'email': ?email,
    });
    final person = PersonEntity.fromJson(response.data as Map<String, dynamic>);
    state = AsyncData(person);
    return person;
  }
}
