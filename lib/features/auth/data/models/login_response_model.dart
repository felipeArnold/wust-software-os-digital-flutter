import 'package:wust_os_digital/features/auth/domain/entities/tenant_entity.dart';
import 'package:wust_os_digital/features/auth/domain/entities/user_entity.dart';

class LoginResponseModel {
  const LoginResponseModel({
    required this.token,
    required this.user,
    required this.tenant,
    required this.creditBalance,
  });

  final String token;
  final UserEntity user;
  final TenantEntity tenant;
  final int creditBalance;

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    final tenantJson = json['tenant'] as Map<String, dynamic>;
    final tenant = TenantEntity(
      id: tenantJson['id'] as int,
      name: tenantJson['name'] as String,
      country: tenantJson['country'] as String,
      currency: tenantJson['currency'] as String,
      timezone: tenantJson['timezone'] as String,
      locale: tenantJson['locale'] as String? ?? 'pt_BR',
    );

    final userJson = json['user'] as Map<String, dynamic>;
    final creditBalance = json['credit_balance'] as int? ?? 0;

    return LoginResponseModel(
      token: json['token'] as String,
      tenant: tenant,
      creditBalance: creditBalance,
      user: UserEntity(
        id: userJson['id'] as int,
        name: userJson['name'] as String,
        email: userJson['email'] as String,
        tenant: tenant,
        creditBalance: creditBalance,
      ),
    );
  }
}
