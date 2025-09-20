import 'package:dartz/dartz.dart';
import 'package:clean_arc/core/errors/failures.dart';
import 'package:clean_arc/features/authentication/domain/entities/auth_result_entity.dart';

abstract class AuthenticationRepository {
  Future<Either<Failure, AuthResultEntity>> login(
    String email,
    String password,
  );
  Future<Either<Failure, AuthResultEntity>> signup(
    String email,
    String password,
  );
  Future<Either<Failure, AuthResultEntity>> setupAccount(
    String userId,
    String name,
  );
  Future<Either<Failure, Unit>> logout();
}
