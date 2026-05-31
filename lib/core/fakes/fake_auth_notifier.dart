import 'package:wust_os_digital/features/auth/domain/entities/tenant_entity.dart';
import 'package:wust_os_digital/features/auth/domain/entities/user_entity.dart';
import 'package:wust_os_digital/features/auth/presentation/providers/auth_provider.dart';

class FakeAuthNotifier extends AuthNotifier {
  static final _fakeTenant = TenantEntity(
    id: 1,
    name: 'Oficina Premium Auto',
    country: 'BR',
    currency: 'BRL',
    timezone: 'America/Sao_Paulo',
    locale: 'pt_BR',
  );

  static final _fakeUser = UserEntity(
    id: 1,
    name: 'Carlos Silva',
    email: 'carlos@wustsoftware.com',
    tenant: _fakeTenant,
    creditBalance: 8,
  );

  @override
  UserEntity? build() => _fakeUser;
}
