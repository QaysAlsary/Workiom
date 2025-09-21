import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:workiom/src/core/end_points.dart';
import '../../models/password_complexity.dart';

class ApiException implements Exception {
  final String message;
  ApiException(this.message);
  @override
  String toString() => message;
}

class ApiService {
  ApiService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;
  final String baseUrl = ApiEndpoints.baseUrl;

  Future<PasswordComplexitySetting> getPasswordComplexity() async {
    final uri = Uri.parse('$baseUrl${ApiEndpoints.getPasswordComplexity}');
    final resp = await _client.get(uri);
    if (resp.statusCode == 200) {
      final jsonBody = jsonDecode(resp.body);
      final data = jsonBody['result'] ?? jsonBody;
      return PasswordComplexitySetting.fromJson(Map<String, dynamic>.from(data));
    } else {
      throw ApiException('Failed to fetch password rules (${resp.statusCode})');
    }
  }

  Future<List<Map<String, dynamic>>> getEditions() async {
    final uri = Uri.parse('$baseUrl${ApiEndpoints.getEditions}');
    final resp = await _client.get(uri);
    if (resp.statusCode == 200) {
      final decoded = jsonDecode(resp.body);
      final raw = decoded['result'] ?? decoded;
      if (raw is Map<String, dynamic>) {
        if (raw.containsKey('items') && raw['items'] is List) {
          return List<Map<String, dynamic>>.from(raw['items']);
        }

        final possible = raw['editionSelectList'] ?? raw['editions'] ?? raw['items'];
        if (possible is List) {
          return List<Map<String, dynamic>>.from(possible);
        }
      } else if (raw is List) {
        return List<Map<String, dynamic>>.from(raw);
      }


      return [];
    } else {
      throw ApiException('Failed to fetch editions (${resp.statusCode})');
    }
  }


  Future<Map<String, dynamic>> isTenantAvailable(String tenancyName) async {
    final uri = Uri.parse('$baseUrl${ApiEndpoints.isTenantAvailable}');
    final resp = await _client.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'tenancyName': tenancyName}),
    );
    if (resp.statusCode == 200) {
      final decoded = jsonDecode(resp.body);
      return Map<String, dynamic>.from(decoded['result'] ?? {});
    } else {
      throw ApiException('Tenant check error ${resp.statusCode}');
    }
  }


  Future<Map<String, dynamic>> registerTenant({
    required String adminEmail,
    required String adminPassword,
    required String firstName,
    required String lastName,
    required int editionId,
    required String tenancyName,
  }) async {
    final uri = Uri.parse('$baseUrl${ApiEndpoints.registerTenant}');
    final body = {
      'adminEmailAddress': adminEmail,
      'adminPassword': adminPassword,
      'adminFirstName': firstName,
      'adminLastName': lastName,
      'editionId': editionId,
      'name': tenancyName,
      'tenancyName': tenancyName,
      'captchaResponse': null
    };

    final resp = await _client.post(uri, headers: {'Content-Type': 'application/json'}, body: jsonEncode(body));
    if (resp.statusCode == 200 || resp.statusCode == 201) {
      final decoded = jsonDecode(resp.body);
      return Map<String, dynamic>.from(decoded['result'] ?? {});
    } else {
      throw ApiException('Register tenant failed: ${resp.statusCode} ${resp.body}');
    }
  }


  Future<Map<String, dynamic>> authenticate({
    required String userNameOrEmail,
    required String password,
    String? tenantName,
    String ianaTimeZone = 'UTC',
  }) async {
    final uri = Uri.parse('$baseUrl${ApiEndpoints.authenticate}');
    final body = {
      'userNameOrEmailAddress': userNameOrEmail,
      'password': password,
      'tenantName': tenantName,
      'ianaTimeZone': ianaTimeZone,
      'rememberClient': false,
      'singleSignIn': false,
      'returnUrl': null
    };
    final resp = await _client.post(uri, headers: {'Content-Type': 'application/json'}, body: jsonEncode(body));
    if (resp.statusCode == 200) {
      final decoded = jsonDecode(resp.body);
      return Map<String, dynamic>.from(decoded['result'] ?? {});
    } else {
      throw ApiException('Authentication failed: ${resp.statusCode}');
    }
  }
}
