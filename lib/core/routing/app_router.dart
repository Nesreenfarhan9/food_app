import 'package:app_food/core/helpers/utils/set_up.dart';
import 'package:app_food/core/routing/routes_names.dart';
import 'package:app_food/features/auth/login/presentation/cubit/login_cubit.dart';
import 'package:app_food/features/auth/login/presentation/screens/login_screen.dart';
import 'package:app_food/features/auth/signUp/presentation/cubit/sign_up_cubit.dart';
import 'package:app_food/features/auth/signUp/presentation/screens/sign_up_screen.dart';
import 'package:app_food/features/cart/presentation/screens/cart_screen.dart';
import 'package:app_food/features/cart/presentation/widgets/success_order_screen.dart';
import 'package:app_food/features/home/presentation/screens/home_screen.dart';
import 'package:app_food/features/layout/presentation/screens/layout_screen.dart';
import 'package:app_food/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:app_food/features/onboarding/presentation/widgets/second_onboard_screen.dart';
import 'package:app_food/features/search/presentation/screens/search_screen.dart';
import 'package:app_food/features/splash/presentation/screens/splash_screen.dart';
import 'package:app_food/product/presentation/screens/product_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static final routes = GoRouter(
    initialLocation: RoutesNames.layout,
    routes: [
      GoRoute(path: "/", builder: (context, state) => const SplashScreen()),
      GoRoute(
        path: RoutesNames.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: RoutesNames.secondOnboarding,
        builder: (context, state) => const SecondOnboardScreen(),
      ),
      GoRoute(
        path: RoutesNames.login,
        builder: (context, state) => BlocProvider(
          create: (context) => getIt<LoginCubit>(),
          child: const LoginScreen(),
        ),
      ),
      GoRoute(
        path: RoutesNames.signUp,
        builder: (context, state) => BlocProvider(
          create: (context) => getIt<SignUpCubit>(),
          child: const SignUpScreen(),
        ),
      ),
      GoRoute(
        path: RoutesNames.home,
        builder: (context, state) => const HomeScreen(),
      ),
        GoRoute(
        path: RoutesNames.orderSuccess,
        builder: (context, state) => const SuccessOrderScreen(),
      ),
      GoRoute(
        path: RoutesNames.layout,
        builder: (context, state) => const LayoutScreen(),
      ),
       GoRoute(
        path: RoutesNames.produce,
        builder: (context, state) => const ProductScreen(),
      ),
      GoRoute(
        path: RoutesNames.cart,
        builder: (context, state) => const CartScreen(),
      ),
      GoRoute(
        path: RoutesNames.search,
        builder: (context, state) {
          final category = state.extra as String;

          return SearchScreen(category: category);
        },
      ),
    ],
  );
}
