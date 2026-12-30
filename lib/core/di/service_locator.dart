import 'package:doctor_appointment_consultation_app/core/network/firebase_service.dart';
import 'package:doctor_appointment_consultation_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:doctor_appointment_consultation_app/features/auth/data/repos/auth_repo_impl.dart';
import 'package:doctor_appointment_consultation_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:doctor_appointment_consultation_app/features/auth/domain/usecases/get_current_user_use_case.dart';
import 'package:doctor_appointment_consultation_app/features/auth/domain/usecases/register_use_case.dart';
import 'package:doctor_appointment_consultation_app/features/auth/domain/usecases/sign_in_use_case.dart';
import 'package:doctor_appointment_consultation_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;
// 2. Register them at app startup
Future<void> configureDependencies() async {
  getIt.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  getIt.registerLazySingleton<FirebaseService>(
    () => FirebaseService(getIt<FirebaseAuth>()),
  );
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSource(getIt()),
  );

  getIt.registerLazySingleton<AuthRepository>(() => AuthRepoImpl(getIt()));
  getIt.registerLazySingleton(() => GetCurrentUserUseCase(getIt()));
  getIt.registerLazySingleton(() => SignInUseCase(getIt()));
  getIt.registerLazySingleton(() => RegisterUseCase(getIt()));
  getIt.registerFactory(
    () => AuthCubit(signInUseCase: getIt(), registerUseCase: getIt()),
  );
}
