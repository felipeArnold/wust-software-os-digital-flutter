import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:wust_os_digital/core/api/api_client.dart';
import 'package:wust_os_digital/core/storage/secure_storage.dart';
import 'package:wust_os_digital/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:wust_os_digital/features/auth/domain/entities/user_entity.dart';

final navigatorKeyProvider = Provider<GlobalKey<NavigatorState>>(
  (_) => GlobalKey<NavigatorState>(),
);

final secureStorageProvider = Provider<SecureStorage>(
  (_) => const SecureStorage(FlutterSecureStorage()),
);

final dioProvider = Provider<Dio>((ref) {
  final storage = ref.watch(secureStorageProvider);
  final navigatorKey = ref.watch(navigatorKeyProvider);

  return buildDio(
    storage: storage,
    onInsufficientCredits: (_) {
      navigatorKey.currentState?.pushNamed('/credits');
    },
    onUnauthorized: () async {
      await storage.clearAll();
      navigatorKey.currentState?.pushNamedAndRemoveUntil('/login', (_) => false);
    },
  );
});

final authDatasourceProvider = Provider<AuthRemoteDatasource>(
  (ref) => AuthRemoteDatasource(ref.watch(dioProvider)),
);

final authNotifierProvider = NotifierProvider<AuthNotifier, UserEntity?>(
  AuthNotifier.new,
);

class AuthNotifier extends Notifier<UserEntity?> {
  @override
  UserEntity? build() => null;

  Future<void> login({required String email, required String password}) async {
    final datasource = ref.read(authDatasourceProvider);
    final storage = ref.read(secureStorageProvider);

    final response = await datasource.login(email: email, password: password);
    await storage.saveToken(response.token);
    await storage.saveTenantSettings(
      country: response.tenant.country,
      locale: response.tenant.locale,
      currency: response.tenant.currency,
      timezone: response.tenant.timezone,
    );
    state = response.user;
  }

  Future<void> register({
    required String name,
    required String workshopName,
    required String email,
    required String password,
    required String passwordConfirmation,
    required String country,
    required String currency,
    required String timezone,
  }) async {
    final datasource = ref.read(authDatasourceProvider);
    final storage = ref.read(secureStorageProvider);

    final response = await datasource.register(
      name: name,
      workshopName: workshopName,
      email: email,
      password: password,
      passwordConfirmation: passwordConfirmation,
      country: country,
      currency: currency,
      timezone: timezone,
    );
    await storage.saveToken(response.token);
    await storage.saveTenantSettings(
      country: response.tenant.country,
      locale: response.tenant.locale,
      currency: response.tenant.currency,
      timezone: response.tenant.timezone,
    );
    state = response.user;
  }

  Future<void> logout() async {
    await ref.read(secureStorageProvider).clearAll();
    state = null;
  }

  void updateCreditBalance(int balance) {
    if (state == null) return;
    state = UserEntity(
      id: state!.id,
      name: state!.name,
      email: state!.email,
      tenant: state!.tenant,
      creditBalance: balance,
    );
  }
}
