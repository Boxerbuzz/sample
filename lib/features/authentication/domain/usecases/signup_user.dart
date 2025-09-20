import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:clean_arc/core/errors/failures.dart';
import 'package:clean_arc/core/usecases/usecase.dart';
import 'package:clean_arc/features/authentication/domain/entities/auth_result_entity.dart';
import 'package:clean_arc/features/authentication/domain/repositories/authentication_repository.dart';

class SignupUser implements UseCase<AuthResultEntity, SignupParams> {
  final AuthenticationRepository repository;

  SignupUser(this.repository);

  @override
  Future<Either<Failure, AuthResultEntity>> call(SignupParams params) async {
    return await repository.signup(params.email, params.password);
  }
}

class SignupParams extends Equatable {
  final String email;
  final String password;

  const SignupParams({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}
