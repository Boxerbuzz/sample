import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:clean_arc/core/errors/failures.dart';
import 'package:clean_arc/core/usecases/usecase.dart';
import 'package:clean_arc/features/authentication/domain/entities/auth_result_entity.dart';
import 'package:clean_arc/features/authentication/domain/repositories/authentication_repository.dart';

class SetupAccount implements UseCase<AuthResultEntity, SetupAccountParams> {
  final AuthenticationRepository repository;

  SetupAccount(this.repository);

  @override
  Future<Either<Failure, AuthResultEntity>> call(
    SetupAccountParams params,
  ) async {
    return await repository.setupAccount(params.userId, params.name);
  }
}

class SetupAccountParams extends Equatable {
  final String userId;
  final String name;

  const SetupAccountParams({required this.userId, required this.name});

  @override
  List<Object?> get props => [userId, name];
}
