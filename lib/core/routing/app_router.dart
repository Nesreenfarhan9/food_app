import 'package:app_food/core/helpers/utils/set_up.dart';
import 'package:app_food/core/routing/routes_names.dart';
import 'package:app_food/features/auth/login/presentation/cubit/login_cubit.dart';
import 'package:app_food/features/auth/login/presentation/screens/login_screen.dart';
import 'package:app_food/features/auth/signUp/presentation/cubit/sign_up_cubit.dart';
import 'package:app_food/features/auth/signUp/presentation/screens/sign_up_screen.dart';
import 'package:app_food/features/cart/presentation/screens/cart_screen.dart';
import 'package:app_food/features/cart/presentation/widgets/success_order_screen.dart';
import 'package:app_food/features/home/data/model/popular/product_model.dart';
import 'package:app_food/features/home/presentation/Cubit/categoryCubit/category_cubit.dart';
import 'package:app_food/features/home/presentation/Cubit/homeProduct/home_product_cubit.dart';
import 'package:app_food/features/home/presentation/Cubit/productCategory/product_category_cubit.dart';
import 'package:app_food/features/home/presentation/screens/home_screen.dart';
import 'package:app_food/features/layout/presentation/screens/layout_screen.dart';
import 'package:app_food/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:app_food/features/onboarding/presentation/widgets/second_onboard_screen.dart';
import 'package:app_food/features/product/presentation/screens/product_screen.dart';
import 'package:app_food/features/reservation/presentation/cubit/reservation_cubit.dart';
import 'package:app_food/features/reservation/presentation/screens/confirm_reservation_screen.dart';
import 'package:app_food/features/reservation/presentation/screens/reserve_screen.dart';
import 'package:app_food/features/reservation/presentation/screens/table_screen.dart';
import 'package:app_food/features/search/presentation/screens/search_screen.dart';
import 'package:app_food/features/splash/presentation/screens/splash_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static final routes = GoRouter(
    initialLocation: RoutesNames.reservation,
    routes: [
      GoRoute(
        path: "/",
        builder: (context, state) {
          return const SplashScreen();
        },
      ),

      GoRoute(
        path: RoutesNames.onboarding,
        builder: (context, state) {
          return const OnboardingScreen();
        },
      ),

      GoRoute(
        path: RoutesNames.secondOnboarding,
        builder: (context, state) {
          return const SecondOnboardScreen();
        },
      ),

      GoRoute(
        path: RoutesNames.login,
        builder: (context, state) {
          return BlocProvider(
            create: (_) => getIt<LoginCubit>(),
            child: const LoginScreen(),
          );
        },
      ),

      GoRoute(
        path: RoutesNames.signUp,
        builder: (context, state) {
          return BlocProvider(
            create: (_) => getIt<SignUpCubit>(),
            child: const SignUpScreen(),
          );
        },
      ),

      GoRoute(
        path: RoutesNames.home,
        builder: (context, state) {
          return const HomeScreen();
        },
      ),

      GoRoute(
        path: RoutesNames.layout,
        builder: (context, state) {
          return MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (_) {
                  return getIt<CategoryCubit>()..getCategory();
                },
              ),
              BlocProvider(
                create: (_) {
                  return getIt<HomeProductCubit>()
                    ..getHomeProducts("Break Fast");
                },
              ),
              BlocProvider(
                create: (_) {
                  return getIt<ProductCategoryCubit>()
                    ..getProduct("Break Fast");
                },
              ),
            ],
            child: const LayoutScreen(),
          );
        },
      ),

      GoRoute(
        path: RoutesNames.orderSuccess,
        builder: (context, state) {
          return const SuccessOrderScreen();
        },
      ),

      GoRoute(
        path: RoutesNames.reservation,
        builder: (context, state) {
          return const ReserveScreen();
        },
      ),

      GoRoute(
        path: RoutesNames.table,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;

          return BlocProvider(
            create: (_) => getIt<ReservationCubit>(),
            child: TableScreen(
              date: extra["date"] as String,
              time: extra["time"] as String,
              numberPeople: extra["numberPeople"] as int,
            ),
          );
        },
      ),

      GoRoute(
        path: RoutesNames.confirmReservation,
        builder: (context, state) {
          return BlocProvider(
            create: (_) => getIt<ReservationCubit>(),
            child: const ConfirmReservationScreen(),
          );
        },
      ),

      GoRoute(
        path: RoutesNames.produce,
        builder: (context, state) {
          final product = state.extra as ProductModel;

          return ProductScreen(product: product);
        },
      ),

      GoRoute(
        path: RoutesNames.cart,
        builder: (context, state) {
          return const CartScreen();
        },
      ),

      GoRoute(
        path: RoutesNames.search,
        builder: (context, state) {
          final category = state.extra as String;

          return BlocProvider(
            create: (context) {
              return getIt<ProductCategoryCubit>()..getProduct(category);
            },
            child: SearchScreen(category: category),
          );
        },
      ),
    ],
  );
}
