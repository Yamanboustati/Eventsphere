import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/auth/data/datasources/auth_local_data_source.dart';
import '../../features/auth/data/datasources/auth_remote_data_source.dart';
import '../../features/auth/data/repositories/auth_repositories_impl.dart';
import '../../features/auth/domain/repositories/auth_repositories.dart';
import '../../features/auth/domain/usecases/check_auth_state.dart';
import '../../features/auth/domain/usecases/login.dart';
import '../../features/auth/domain/usecases/logout.dart';
import '../../features/auth/domain/usecases/register.dart';
import '../../features/auth/domain/usecases/request_password_reset.dart';
import '../../features/auth/domain/usecases/resend_otp.dart';
import '../../features/auth/domain/usecases/reset_password.dart';
import '../../features/auth/domain/usecases/verify_otp.dart';
import '../../features/auth/domain/usecases/verify_reset_otp.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/home/subfeatures/profile/data/datasources/profile_remote_data_source.dart';
import '../../features/home/subfeatures/profile/data/repositories/profile_repositories_impl.dart';
import '../../features/home/subfeatures/profile/domain/repositories/profile_repository.dart';
import '../../features/home/subfeatures/profile/domain/usecases/delete_profile.dart';
import '../../features/home/subfeatures/profile/domain/usecases/get_profile.dart';
import '../../features/home/subfeatures/profile/domain/usecases/update_profile.dart';
import '../../features/home/subfeatures/profile/presentation/bloc/profile_bloc.dart';
import '../../features/home/subfeatures/wallet/data/datasources/wallet_remote_data_source.dart';
import '../../features/home/subfeatures/wallet/data/repositories/wallet_repositories_impl.dart';
import '../../features/home/subfeatures/wallet/domain/repositories/wallet_repositories.dart';
import '../../features/home/subfeatures/wallet/domain/usecases/get_wallet.dart';
import '../../features/home/subfeatures/wallet/presentation/bloc/bloc.dart';
import '../network/network_info.dart';
import 'app_config.dart';

final getIt = GetIt.instance;

Future<void> init() async {
  //! External
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(sharedPreferences);
  getIt.registerLazySingleton(() => http.Client());
  getIt.registerLazySingleton(() => Connectivity());
  getIt.registerLazySingleton<InternetChecker>(() => InternetCheckerImpl());

  //! Core
  getIt.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImpl(getIt(), getIt()),
  );

  //! Features - Auth
  // bloc
  getIt.registerFactory(
    () => AuthBloc(
      register: getIt(),
      resendOtp: getIt(),
      verifyOtp: getIt(),
      login: getIt(),
      requestPasswordReset: getIt(),
      verifyResetOtp: getIt(),
      resetPassword: getIt(),
      checkAuthStatus: getIt(),
      logout: getIt(),
    ),
  );
  // Use cases
  getIt.registerLazySingleton(() => Register(repository: getIt()));
  getIt.registerLazySingleton(() => ResendOtp(repository: getIt()));
  getIt.registerLazySingleton(() => VerifyOtp(repository: getIt()));
  getIt.registerLazySingleton(() => Login(repository: getIt()));
  getIt.registerLazySingleton(() => RequestPasswordReset(repository: getIt()));
  getIt.registerLazySingleton(() => VerifyResetOtp(repository: getIt()));
  getIt.registerLazySingleton(() => ResetPassword(repository: getIt()));
  getIt.registerLazySingleton(() => CheckAuthStatus(repository: getIt()));
  getIt.registerLazySingleton(() => Logout(repository: getIt()));
  // Repository
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoriesImpl(
      remoteDataSource: getIt(),
      localDataSource: getIt(),
    ),
  );
  // Data sources
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(client: getIt(), baseUrl: AppConfig.baseUrl),
  );
  getIt.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(),
  );

  //! Features - Home

  //! subfeatures - wallet
  // bloc
  getIt.registerFactory(() => WalletBloc(getWalletUsecase: getIt()));
  // Use cases
  getIt.registerLazySingleton(() => GetWalletUsecase(repository: getIt()));
  // Repository
  getIt.registerLazySingleton<WalletRepository>(
    () => WalletRepositoriesImpl(
      localDataSource: getIt(),
      remoteDataSource: getIt(),
    ),
  );
  // Data source
  getIt.registerLazySingleton<WalletRemoteDataSource>(
    () =>
        WalletRemoteDataSourceImpl(client: getIt(), baseUrl: AppConfig.baseUrl),
  );

  //! subfeatures - profile
  // bloc
  getIt.registerFactory(
    () => ProfileBloc(
      getProfile: getIt(),
      updateProfile: getIt(),
      deleteProfile: getIt(),
      logout: getIt(),
    ),
  );
  // Use cases
  getIt.registerLazySingleton(() => GetProfile(repository: getIt()));
  getIt.registerLazySingleton(() => UpdateProfile(repository: getIt()));
  getIt.registerLazySingleton(() => DeleteProfile(repository: getIt()));
  // Repository
  getIt.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(
      localDataSource: getIt(),
      remoteDataSource: getIt(),
    ),
  );
  // Data source
  getIt.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSourceImpl(
      client: getIt(),
      baseUrl: AppConfig.baseUrl,
    ),
  );
}
