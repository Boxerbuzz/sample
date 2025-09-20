import 'package:clean_arc/core/errors/failures.dart';
import 'package:clean_arc/core/usecases/usecase.dart';
import 'package:clean_arc/features/authentication/domain/entities/user_entity.dart';
import 'package:clean_arc/features/authentication/domain/usecases/login_user.dart';
import 'package:clean_arc/features/authentication/domain/usecases/logout_user.dart';
import 'package:clean_arc/features/authentication/domain/usecases/setup_account.dart';
import 'package:clean_arc/features/authentication/domain/usecases/signup_user.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'authentication_event.dart';
part 'authentication_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUser loginUser;
  final SignupUser signupUser;
  final SetupAccount setupAccount;
  final LogoutUser logoutUser;

  AuthBloc({
    required this.loginUser,
    required this.signupUser,
    required this.setupAccount,
    required this.logoutUser,
  }) : super(AuthInitial()) {
    on<_AuthLoginRequested>(_onLoginRequested);
    on<_AuthSignupRequested>(_onSignupRequested);
    on<_AuthAccountSetupRequested>(_onAccountSetupRequested);
    on<_AuthLogoutRequested>(_onLogoutRequested);
  }

  Future<void> _onLoginRequested(
    _AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final result = await loginUser(
      LoginParams(email: event.email, password: event.password),
    );
    result.fold(
      (failure) => emit(AuthError(message: _mapFailureToMessage(failure))),
      (authResult) => emit(AuthAuthenticated(user: authResult.user)),
    );
  }

  Future<void> _onSignupRequested(
    _AuthSignupRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final result = await signupUser(
      SignupParams(email: event.email, password: event.password),
    );
    result.fold(
      (failure) => emit(AuthError(message: _mapFailureToMessage(failure))),
      (authResult) => emit(AuthAuthenticated(user: authResult.user)),
    );
  }

  Future<void> _onAccountSetupRequested(
    _AuthAccountSetupRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final result = await setupAccount(
      SetupAccountParams(userId: event.userId, name: event.name),
    );
    result.fold(
      (failure) => emit(AuthError(message: _mapFailureToMessage(failure))),
      (authResult) => emit(AuthAuthenticated(user: authResult.user)),
    );
  }

  Future<void> _onLogoutRequested(
    _AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final result = await logoutUser(NoParams());
    result.fold(
      (failure) => emit(AuthError(message: _mapFailureToMessage(failure))),
      (_) => emit(AuthUnauthenticated()),
    );
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case const (ServerFailure):
        return (failure as ServerFailure).message;
      case CacheFailure _:
        return (failure as CacheFailure).message;
      case NetworkFailure _:
        return (failure as NetworkFailure).message;
      default:
        return 'Unexpected error';
    }
  }
}
