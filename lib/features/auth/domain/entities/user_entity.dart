import 'package:wust_os_digital/features/auth/domain/entities/tenant_entity.dart';

class UserEntity {
  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.tenant,
    required this.creditBalance,
  });

  final int id;
  final String name;
  final String email;
  final TenantEntity tenant;
  final int creditBalance;
}
