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
import 'package:app_food/features/home/data/repo/concrete_category_repo.dart';
import 'package:app_food/features/home/data/repo/concrete_product_category_repo.dart';
import 'package:app_food/features/home/domain/repo/category_repo_interface.dart';
import 'package:app_food/features/home/domain/repo/product_category_repo_interface.dart';
import 'package:app_food/features/home/domain/usecase/category_use_case.dart';
import 'package:app_food/features/home/domain/usecase/product_category_use_case.dart';
import 'package:app_food/features/home/presentation/Cubit/categoryCubit/category_cubit.dart';
import 'package:app_food/features/home/presentation/Cubit/homeProduct/home_product_cubit.dart';
import 'package:app_food/features/home/presentation/Cubit/productCategory/product_category_cubit.dart';
import 'package:app_food/features/reservation/data/repo/concrete_reservation_repo.dart';
import 'package:app_food/features/reservation/domain/repo/reservation_repo_interface.dart';
import 'package:app_food/features/reservation/domain/usecase/get_last_reservation_usecase.dart';
import 'package:app_food/features/reservation/domain/usecase/get_tables_usecase.dart';
import 'package:app_food/features/reservation/domain/usecase/reserve_table_usecase.dart';
import 'package:app_food/features/reservation/presentation/cubit/reservation_cubit.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final GetIt getIt = GetIt.instance;

void setup() {
  getIt.registerSingletonAsync<Dio>(
    () => DioFactory.getDio(),
  );

  getIt.registerLazySingleton<ApiService>(
    () => ApiService(
      getIt<Dio>(),
    ),
  );

  // ================= LOGIN =================

  getIt.registerLazySingleton<LoginRepoInterface>(
    () => ConcreteLoginRepo(
      getIt<ApiService>(),
    ),
  );

  getIt.registerLazySingleton<LoginUsecase>(
    () => LoginUsecase(
      getIt<LoginRepoInterface>(),
    ),
  );

  getIt.registerFactory<LoginCubit>(
    () => LoginCubit(
      getIt<LoginUsecase>(),
    ),
  );

  // ================= SIGN UP =================

  getIt.registerLazySingleton<SignUpRepoInterface>(
    () => ConcreteSignUpRepo(
      getIt<ApiService>(),
    ),
  );

  getIt.registerLazySingleton<SignUpUsecase>(
    () => SignUpUsecase(
      getIt<SignUpRepoInterface>(),
    ),
  );

  getIt.registerFactory<SignUpCubit>(
    () => SignUpCubit(
      getIt<SignUpUsecase>(),
    ),
  );

  // ================= CATEGORY =================

  getIt.registerLazySingleton<CategoryRepoInterface>(
    () => ConcreteCategoryRepo(
      getIt<ApiService>(),
    ),
  );

  getIt.registerLazySingleton<CategoryUseCase>(
    () => CategoryUseCase(
      getIt<CategoryRepoInterface>(),
    ),
  );

  getIt.registerFactory<CategoryCubit>(
    () => CategoryCubit(
      getIt<CategoryUseCase>(),
    ),
  );

  // ================= PRODUCT CATEGORY =================

  getIt.registerLazySingleton<
      ProductCategoryRepoInterface>(
    () => ConcreteProductCategoryRepo(
      getIt<ApiService>(),
    ),
  );

  getIt.registerLazySingleton<
      ProductCategoryUseCase>(
    () => ProductCategoryUseCase(
      getIt<ProductCategoryRepoInterface>(),
    ),
  );

  getIt.registerFactory<ProductCategoryCubit>(
    () => ProductCategoryCubit(
      getIt<ProductCategoryUseCase>(),
    ),
  );

  // ================= HOME PRODUCT =================

  getIt.registerFactory<HomeProductCubit>(
    () => HomeProductCubit(
      getIt<ProductCategoryUseCase>(),
    ),
  );

  // ================= RESERVATION =================

  getIt.registerLazySingleton<
      ReservationRepoInterface>(
    () => ConcreteReservationRepo(
      getIt<ApiService>(),
    ),
  );

  getIt.registerLazySingleton<GetTablesUsecase>(
    () => GetTablesUsecase(
      getIt<ReservationRepoInterface>(),
    ),
  );

  getIt.registerLazySingleton<ReserveTableUsecase>(
    () => ReserveTableUsecase(
      getIt<ReservationRepoInterface>(),
    ),
  );

  getIt.registerLazySingleton<
      GetLastReservationUsecase>(
    () => GetLastReservationUsecase(
      getIt<ReservationRepoInterface>(),
    ),
  );

  getIt.registerFactory<ReservationCubit>(
    () => ReservationCubit(
      getIt<GetTablesUsecase>(),
      getIt<ReserveTableUsecase>(),
      getIt<GetLastReservationUsecase>(),
    ),
  );
}