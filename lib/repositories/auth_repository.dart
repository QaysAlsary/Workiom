import '../src/services/api_service.dart';
import '../models/password_complexity.dart';

class AuthRepository {
  final ApiService apiService;
  AuthRepository({required this.apiService});

  Future<PasswordComplexitySetting> passwordComplexity() => apiService.getPasswordComplexity();

  Future<List<Map<String, dynamic>>> getEditions() => apiService.getEditions();

  Future<Map<String, dynamic>> checkTenant(String tenancyName) => apiService.isTenantAvailable(tenancyName);

  Future<Map<String, dynamic>> registerTenant({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required int editionId,
    required String tenancyName,
  }) =>
      apiService.registerTenant(
        adminEmail: email,
        adminPassword: password,
        firstName: firstName,
        lastName: lastName,
        editionId: editionId,
        tenancyName: tenancyName,
      );

  Future<Map<String, dynamic>> authenticate({
    required String email,
    required String password,
    String? tenantName,
  }) =>
      apiService.authenticate(userNameOrEmail: email, password: password, tenantName: tenantName);
}
