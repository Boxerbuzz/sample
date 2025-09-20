import 'package:get_it/get_it.dart';
import 'package:clean_arc/core/api/api_client.dart';
import 'package:clean_arc/features/authentication/data/datasources/authentication_remote_datasource.dart';
import 'package:clean_arc/features/authentication/data/repositories/authentication_repository_impl.dart';
import 'package:clean_arc/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:clean_arc/features/authentication/domain/usecases/login_user.dart';
import 'package:clean_arc/features/authentication/domain/usecases/logout_user.dart';
import 'package:clean_arc/features/authentication/domain/usecases/signup_user.dart';
import 'package:clean_arc/features/authentication/domain/usecases/setup_account.dart';
import 'package:clean_arc/features/authentication/presentation/blocs/authentication_bloc.dart';
import 'package:clean_arc/presentation/blocs/app/app_bloc.dart';

final GetIt sl = GetIt.instance;

Future<void> init() async {
  // App Bloc
  sl.registerFactory(() => AppBloc());

  // Features - Authentication
  // Bloc
  sl.registerFactory(
    () => AuthBloc(
      loginUser: sl(),
      signupUser: sl(),
      setupAccount: sl(),
      logoutUser: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => LoginUser(sl()));
  sl.registerLazySingleton(() => SignupUser(sl()));
  sl.registerLazySingleton(() => SetupAccount(sl()));
  sl.registerLazySingleton(() => LogoutUser(sl()));

  // Repository
  sl.registerLazySingleton<AuthenticationRemoteDataSource>(
    () => AuthenticationRemoteDataSourceImpl(apiClient: sl()),
  );

  sl.registerLazySingleton<AuthenticationRepository>(
    () => AuthenticationRepositoryImpl(remoteDataSource: sl()),
  );

  // Core
  sl.registerLazySingleton<ApiClient>(() => ApiClient());

  // You can register other dependencies here as needed
}
