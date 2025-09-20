part of 'authentication_bloc.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();
  const factory AuthEvent.loginRequested({
    required String email,
    required String password,
  }) = _AuthLoginRequested;
  const factory AuthEvent.signupRequested({
    required String email,
    required String password,
  }) = _AuthSignupRequested;
  const factory AuthEvent.accountSetupRequested({
    required String userId,
    required String name,
  }) = _AuthAccountSetupRequested;
  const factory AuthEvent.logoutRequested() = _AuthLogoutRequested;

  @override
  List<Object> get props => [];
}

class _AuthLoginRequested extends AuthEvent {
  final String email;
  final String password;

  const _AuthLoginRequested({required this.email, required this.password});
  @override
  List<Object> get props => [email, password];
}

class _AuthSignupRequested extends AuthEvent {
  final String email;
  final String password;

  const _AuthSignupRequested({required this.email, required this.password});
  @override
  List<Object> get props => [email, password];
}

class _AuthAccountSetupRequested extends AuthEvent {
  final String userId;
  final String name;

  const _AuthAccountSetupRequested({required this.userId, required this.name});

  @override
  List<Object> get props => [userId, name];
}

class _AuthLogoutRequested extends AuthEvent {
  const _AuthLogoutRequested();
}
