abstract class ApiEndpoints{
static const String baseUrl = 'https://api.workiom.club';
static const String getPasswordComplexity = '/api/services/app/Profile/GetPasswordComplexitySetting';
static const String getEditions ='/api/services/app/Edition/GetEditionsForSelect';
static const String isTenantAvailable ='/api/services/app/Account/IsTenantAvailable';
static const String registerTenant ='/api/services/app/TenantRegistration/RegisterTenant';
static const String authenticate ='/api/TokenAuth/Authenticate';

}