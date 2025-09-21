import 'package:equatable/equatable.dart';
import '../../models/password_complexity.dart';

enum SignupStep { intro, emailPassword, company, success }

class SignupState extends Equatable {
  final SignupStep step;

  final String email;
  final String password;
  final String tenancy;
  final String firstName;
  final String lastName;


  final bool tenantAvailable;
  final bool loading;
  final String? error;


  final PasswordComplexitySetting? complexity;
  final List<Map<String, dynamic>> editions;
  final int? selectedEditionId;

  const SignupState({
    this.step = SignupStep.intro,
    this.email = '',
    this.password = '',
    this.tenancy = '',
    this.firstName = '',
    this.lastName = '',
    this.tenantAvailable = false,
    this.loading = false,
    this.error,
    this.complexity,
    this.editions = const [],
    this.selectedEditionId,
  });

  SignupState copyWith({
    SignupStep? step,
    String? email,
    String? password,
    String? tenancy,
    String? firstName,
    String? lastName,
    bool? tenantAvailable,
    bool? loading,
    String? error,
    PasswordComplexitySetting? complexity,
    List<Map<String, dynamic>>? editions,
    int? selectedEditionId,
  }) {
    return SignupState(
      step: step ?? this.step,
      email: email ?? this.email,
      password: password ?? this.password,
      tenancy: tenancy ?? this.tenancy,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      tenantAvailable: tenantAvailable ?? this.tenantAvailable,
      loading: loading ?? this.loading,
      error: error,
      complexity: complexity ?? this.complexity,
      editions: editions ?? this.editions,
      selectedEditionId: selectedEditionId ?? this.selectedEditionId,
    );
  }

  @override
  List<Object?> get props => [
    step,
    email,
    password,
    tenancy,
    firstName,
    lastName,
    tenantAvailable,
    loading,
    error,
    complexity,
    editions,
    selectedEditionId,
  ];
}
