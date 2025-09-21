import 'package:equatable/equatable.dart';

abstract class SignupEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class SignupLoadInitial extends SignupEvent {}

class SignupEmailChanged extends SignupEvent {
  final String email;
  SignupEmailChanged(this.email);
  @override
  List<Object?> get props => [email];
}

class SignupPasswordChanged extends SignupEvent {
  final String password;
  SignupPasswordChanged(this.password);
  @override
  List<Object?> get props => [password];
}

class SignupTenancyChanged extends SignupEvent {
  final String tenancy;
  SignupTenancyChanged(this.tenancy);
  @override
  List<Object?> get props => [tenancy];
}

class SignupFirstNameChanged extends SignupEvent {
  final String firstName;
  SignupFirstNameChanged(this.firstName);
  @override
  List<Object?> get props => [firstName];
}

class SignupLastNameChanged extends SignupEvent {
  final String lastName;
  SignupLastNameChanged(this.lastName);
  @override
  List<Object?> get props => [lastName];
}

class SignupEditionSelected extends SignupEvent {
  final int editionId;
  SignupEditionSelected(this.editionId);
  @override
  List<Object?> get props => [editionId];
}

class SignupRegisterRequested extends SignupEvent {}
