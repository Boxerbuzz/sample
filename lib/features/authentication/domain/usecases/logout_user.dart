import 'package:dartz/dartz.dart';
import 'package:clean_arc/core/errors/failures.dart';
import 'package:clean_arc/core/usecases/usecase.dart';
import 'package:clean_arc/features/authentication/domain/repositories/authentication_repository.dart';

class LogoutUser implements UseCase<Unit, NoParams> {
  final AuthenticationRepository repository;

  LogoutUser(this.repository);

  @override
  Future<Either<Failure, Unit>> call(NoParams params) async {
    return await repository.logout();
  }
}
