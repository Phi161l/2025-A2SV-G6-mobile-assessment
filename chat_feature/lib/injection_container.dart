import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:internet_connection_checker/internet_connection_checker.dart';

import 'core/network/network_info.dart';
import 'features/auth/data/datasources/local_data_source.dart';       // interface
import 'features/auth/data/datasources/local_data_source_impl.dart';  // implementation
import 'features/auth/data/datasources/remote_data_source.dart';      // interface
import 'features/auth/data/datasources/remote_data_source_impl.dart'; // implementation
import 'features/auth/data/repository/auth_repository_impl.dart';
import 'features/auth/domain/repository/auth_repository.dart';
import 'features/auth/domain/usecases/check_authenticated_usecase.dart';
import 'features/auth/domain/usecases/login_usecase.dart';
import 'features/auth/domain/usecases/logout_usecase.dart';
import 'features/auth/domain/usecases/signup_usecase.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // EXTERNAL DEPENDENCIES
  sl.registerLazySingleton(() => http.Client());
  sl.registerLazySingleton(
    () => InternetConnectionChecker.createInstance(
      checkTimeout: const Duration(seconds: 3),
      checkInterval: const Duration(seconds: 5),
    ),
  );
  sl.registerLazySingleton(() => const FlutterSecureStorage());

  // CORE SERVICES
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));

  // DATA SOURCES
  sl.registerLazySingleton<RemoteDataSource>(() => RemoteDataSourceImpl(client: sl()));
  sl.registerLazySingleton<LocalDataSource>(() => LocalDataSourceImpl(storage: sl()));

  // REPOSITORY
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // DOMAIN USE CASES
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => LogoutUseCase(sl()));
  sl.registerLazySingleton(() => SignupUseCase(sl()));
  sl.registerLazySingleton(() => CheckAuthenticatedUseCase(sl()));

  // PRESENTATION - BLoC
  sl.registerFactory(
    () => AuthBloc(
      signupUseCase: sl(),
      loginUseCase: sl(),
      logoutUseCase: sl(),
      checkAuthenticatedUseCase: sl(),
    ),
  );
}
