import 'package:dio/dio.dart';
import 'package:clean_arc/core/api/api_client.dart';
import 'package:clean_arc/features/authentication/data/models/user_model.dart';

abstract class AuthenticationRemoteDataSource {
  Future<UserModel> login(String email, String password);
  Future<UserModel> signup(String email, String password);
  Future<UserModel> setupAccount(String userId, String name);
  Future<void> logout();
}

class AuthenticationRemoteDataSourceImpl
    implements AuthenticationRemoteDataSource {
  final ApiClient apiClient;

  AuthenticationRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<UserModel> login(String email, String password) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    if (email == "test@example.com" && password == "password") {
      return const UserModel(
        id: '1',
        email: 'test@example.com',
        name: 'Test User',
      );
    } else {
      throw DioException(
        requestOptions: RequestOptions(path: '/login'),
        response: Response(
          requestOptions: RequestOptions(path: '/login'),
          statusCode: 401,
          data: {'message': 'Invalid credentials'},
        ),
      );
    }
  }

  @override
  Future<UserModel> signup(String email, String password) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    return const UserModel(id: '2', email: 'new@example.com', name: 'New User');
  }

  @override
  Future<UserModel> setupAccount(String userId, String name) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    return UserModel(
      id: userId,
      email: 'email@example.com',
      name: name,
    ); // Dummy email
  }

  @override
  Future<void> logout() async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    return;
  }
}
