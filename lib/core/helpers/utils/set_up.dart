import 'package:app_food/core/helpers/apis/api_service.dart';
import 'package:app_food/core/helpers/apis/dio_factory.dart';
import 'package:app_food/features/auth/login/data/repo/concrete_login_repo.dart';
import 'package:app_food/features/auth/login/domain/repo/login_repo_interface.dart';
import 'package:app_food/features/auth/login/domain/usecase/login_usecase.dart';
import 'package:app_food/features/auth/login/presentation/cubit/login_cubit.dart';
import 'package:app_food/features/auth/signUp/data/repo/concrete_sign_up_repo.dart';
import 'package:app_food/features/auth/signUp/domain/sign_up_repo_interface.dart';
import 'package:app_food/features/auth/signUp/domain/usecase/sign_up_usecase.dart';
import 'package:app_food/features/auth/signUp/presentation/cubit/sign_up_cubit.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final GetIt getIt = GetIt.instance;
void setup() {
  getIt.registerSingletonAsync<Dio>(() => DioFactory.getDio());
  getIt.registerLazySingleton<ApiService>(() => ApiService(getIt<Dio>()));
  //login
  getIt.registerLazySingleton<LoginRepoInterface>(
    () => ConcreteLoginRepo(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<LoginUsecase>(
    () => LoginUsecase(getIt<LoginRepoInterface>()),
  );
  getIt.registerFactory<LoginCubit>(() => LoginCubit(getIt<LoginUsecase>()));

  //signUp
  getIt.registerLazySingleton<SignUpRepoInterface>(
    () => ConcreteSignUpRepo(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<SignUpUsecase>(
    () => SignUpUsecase(getIt<SignUpRepoInterface>()),
  );
  getIt.registerFactory<SignUpCubit>(()=> SignUpCubit(getIt<SignUpUsecase>()));
}
