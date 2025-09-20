import 'package:clean_arc/core/errors/failures.dart';
import 'package:clean_arc/features/authentication/data/datasources/authentication_remote_datasource.dart';
import 'package:clean_arc/features/authentication/domain/entities/auth_result_entity.dart';
import 'package:clean_arc/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class AuthenticationRepositoryImpl implements AuthenticationRepository {
  final AuthenticationRemoteDataSource remoteDataSource;

  AuthenticationRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, AuthResultEntity>> login(
    String email,
    String password,
  ) async {
    try {
      final userModel = await remoteDataSource.login(email, password);
      // In a real app, you'd get a token and create an AuthResultModel
      return Right(AuthResultEntity(user: userModel, token: 'dummy_token'));
    } on DioException catch (e) {
      return Left(
        ServerFailure(
          message: e.response?.data['message'] ?? e.message ?? 'Login failed',
        ),
      );
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, AuthResultEntity>> signup(
    String email,
    String password,
  ) async {
    try {
      final userModel = await remoteDataSource.signup(email, password);
      return Right(AuthResultEntity(user: userModel, token: 'dummy_token'));
    } on DioException catch (e) {
      return Left(
        ServerFailure(
          message: e.response?.data['message'] ?? e.message ?? 'Signup failed',
        ),
      );
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, AuthResultEntity>> setupAccount(
    String userId,
    String name,
  ) async {
    try {
      final userModel = await remoteDataSource.setupAccount(userId, name);
      return Right(AuthResultEntity(user: userModel, token: 'dummy_token'));
    } on DioException catch (e) {
      return Left(
        ServerFailure(
          message:
              e.response?.data['message'] ??
              e.message ??
              'Account setup failed',
        ),
      );
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> logout() async {
    try {
      await remoteDataSource.logout();
      return const Right(unit);
    } on DioException catch (e) {
      return Left(
        ServerFailure(
          message: e.response?.data['message'] ?? e.message ?? 'Logout failed',
        ),
      );
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
