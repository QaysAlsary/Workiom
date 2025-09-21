import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repositories/auth_repository.dart';
import 'signup_event.dart';
import 'signup_state.dart';

class SignupBloc extends Bloc<SignupEvent, SignupState> {
  final AuthRepository authRepository;

  SignupBloc({required this.authRepository}) : super(const SignupState()) {
    on<SignupLoadInitial>(_onLoadInitial);
    on<SignupEmailChanged>(_onEmailChanged);
    on<SignupPasswordChanged>(_onPasswordChanged);
    on<SignupTenancyChanged>(_onTenancyChanged);
    on<SignupFirstNameChanged>(_onFirstNameChanged);
    on<SignupLastNameChanged>(_onLastNameChanged);
    on<SignupEditionSelected>(_onEditionSelected);
    on<SignupRegisterRequested>(_onRegisterRequested);
  }

  Future<void> _onLoadInitial(SignupLoadInitial e, Emitter<SignupState> emit) async {
    emit(state.copyWith(loading: true, error: null));
    try {
      final rules = await authRepository.passwordComplexity();
      final editions = await authRepository.getEditions();

      int? defaultId;
      if (editions.isNotEmpty) {
        final first = editions.first;
        defaultId = first['id'] is int ? first['id'] as int : int.tryParse('${first['id']}') ?? 0;
      }

      emit(state.copyWith(
        loading: false,
        complexity: rules,
        editions: editions,
        selectedEditionId: state.selectedEditionId ?? defaultId,
      ));
    } catch (ex) {
      emit(state.copyWith(loading: false, error: null));
    }
  }

  void _onEmailChanged(SignupEmailChanged e, Emitter<SignupState> emit) {
    emit(state.copyWith(email: e.email, error: null));
  }

  void _onPasswordChanged(SignupPasswordChanged e, Emitter<SignupState> emit) {
    emit(state.copyWith(password: e.password, error: null));
  }



  Future<void> _onTenancyChanged(SignupTenancyChanged e, Emitter<SignupState> emit) async {
    final tenancy = e.tenancy;
    emit(state.copyWith(tenancy: tenancy, loading: true, tenantAvailable: false, error: null));

    await Future.delayed(const Duration(milliseconds: 600));

    if (tenancy != state.tenancy) return;

    try {
      final result = await authRepository.checkTenant(tenancy);
      final tenantId = result['tenantId'];
      final available = tenantId == null;
      emit(state.copyWith(loading: false, tenantAvailable: available));
    } catch (ex) {
      emit(state.copyWith(loading: false, tenantAvailable: false, error: ex.toString()));
    }
  }

  void _onFirstNameChanged(SignupFirstNameChanged e, Emitter<SignupState> emit) {
    emit(state.copyWith(firstName: e.firstName));
  }

  void _onLastNameChanged(SignupLastNameChanged e, Emitter<SignupState> emit) {
    emit(state.copyWith(lastName: e.lastName));
  }

  void _onEditionSelected(SignupEditionSelected e, Emitter<SignupState> emit) {
    emit(state.copyWith(selectedEditionId: e.editionId));
  }

  Future<void> _onRegisterRequested(SignupRegisterRequested e, Emitter<SignupState> emit) async {
    emit(state.copyWith(loading: true, error: null));
    try {
      final editionId = state.selectedEditionId ?? 2;
      await authRepository.registerTenant(
        email: state.email,
        password: state.password,
        firstName: state.firstName,
        lastName: state.lastName,
        editionId: editionId,
        tenancyName: state.tenancy,
      );

      await authRepository.authenticate(email: state.email, password: state.password, tenantName: state.tenancy);

      emit(state.copyWith(loading: false, step: SignupStep.success));
    } catch (ex) {
      emit(state.copyWith(loading: false, error: ex.toString()));
    }
  }

  @override
  Future<void> close() {
    return super.close();
  }
}
