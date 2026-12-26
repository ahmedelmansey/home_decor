import 'package:get_it/get_it.dart';
import 'package:home_decor/core/auth/local_data/preferences_manager.dart';
import 'package:home_decor/core/auth/network/auth_client.dart';
import 'package:home_decor/core/auth/network/auth_client_impl.dart';
import 'package:home_decor/core/auth/network/storage_client.dart';
import 'package:home_decor/core/auth/network/storage_client_impl.dart';
import 'package:home_decor/features/auth/data/datasources/email_auth_datasource.dart';
import 'package:home_decor/features/auth/data/datasources/email_auth_datasource_impl.dart';
import 'package:home_decor/features/auth/data/datasources/profile_auth_datasource.dart';
import 'package:home_decor/features/auth/data/datasources/profile_auth_datasource_impl.dart';
import 'package:home_decor/features/auth/data/datasources/session_auth_datasource.dart';
import 'package:home_decor/features/auth/data/datasources/session_auth_datasource_impl.dart';
import 'package:home_decor/features/auth/data/datasources/social_auth_datasource.dart';
import 'package:home_decor/features/auth/data/datasources/social_auth_datasource_impl.dart';
import 'package:home_decor/features/auth/data/repositories/email_auth_repository_impl.dart';
import 'package:home_decor/features/auth/data/repositories/profile_auth_repository_impl.dart';
import 'package:home_decor/features/auth/data/repositories/session_auth_repository_impl.dart';
import 'package:home_decor/features/auth/data/repositories/social_auth_repository_impl.dart';
import 'package:home_decor/features/auth/domain/repositories/email_auth_repository.dart';
import 'package:home_decor/features/auth/domain/repositories/profile_auth_repository.dart';
import 'package:home_decor/features/auth/domain/repositories/session_auth_repository.dart';
import 'package:home_decor/features/auth/domain/repositories/social_auth_repository.dart';
import 'package:home_decor/features/auth/presentaion/bloc/email_bloc/email_auth_bloc.dart';
import 'package:home_decor/features/auth/presentaion/bloc/profile_bloc/profile_auth_bloc.dart';
import 'package:home_decor/features/auth/presentaion/bloc/session_bloc/session_auth_bloc.dart';
import 'package:home_decor/features/auth/presentaion/bloc/social_bloc/social_auth_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  sl.registerSingletonAsync<PreferencesManager>(() async {
    final prefs = PreferencesManager();
    await prefs.init();
    return prefs;
  });
  await sl.allReady();
  sl.registerLazySingleton<AuthClient>(
    () => AuthClientImpl(
      Supabase.instance.client.auth,
      Supabase.instance.client.functions,
    ),
  );

  sl.registerLazySingleton<StorageClient>(
    () => StorageClientImpl(Supabase.instance.client),
  );

  // ===== Auth DataSources =====
  sl.registerLazySingleton<EmailAuthDatasource>(
    () => EmailAuthDatasourceImpl(sl()),
  );
  sl.registerLazySingleton<ProfileAuthDatasource>(
    () => ProfileAuthDatasourceImpl(sl(), sl()),
  );
  sl.registerLazySingleton<SessionAuthDatasource>(
    () => SessionAuthDatasourceImpl(sl()),
  );
  sl.registerLazySingleton<SocialAuthDatasource>(
    () => SocialAuthDatasourceImpl(sl()),
  );

  // ===== Auth Repositories =====

  sl.registerLazySingleton<ProfileAuthRepository>(
    () => ProfileRepositoryImpl(profileAuthDataSource: sl()),
  );
  sl.registerLazySingleton<EmailAuthRepository>(
    () => EmailAuthRepositoryImpl(emailAuthDataSource: sl()),
  );
  sl.registerLazySingleton<SessionAuthRepository>(
    () => SessionAuthRepositoryImpl(sessionAuthDatasource: sl()),
  );
  sl.registerLazySingleton<SocialAuthRepository>(
    () => SocialAuthRepositoryImpl(socialAuthDatasource: sl()),
  );

  // ===== Auth Repositories =====
  sl.registerFactory(() => EmailAuthBloc(emailAuthRepository: sl()));
  sl.registerFactory(() => ProfileAuthBloc(profileAuthRepository: sl()));
  sl.registerFactory(() => SessionBloc(sessionRepository: sl()));
  sl.registerFactory(() => SocialAuthBloc(socialAuthRepository: sl()));
}
