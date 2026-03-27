import 'package:go_router/go_router.dart';
import 'package:uxentia/core/routes/custom_transitions.dart';
import 'package:uxentia/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:uxentia/features/auth/presentation/screens/login_screen.dart';
import 'package:uxentia/features/auth/presentation/screens/splash_screen.dart';
import 'package:uxentia/features/home/presentation/screens/home_screen.dart';
import 'package:uxentia/features/catalog/presentation/screens/catalog_screen.dart';
import 'package:uxentia/features/basic_inputs/presentation/screens/basic_inputs_screen.dart';

final List<RouteBase> routes = [
  GoRoute(
    path: '/basic-inputs',
    pageBuilder: (context, state) => CustomTransitions.fade(
      context: context,
      state: state,
      child: const BasicInputsScreen(),
    ),
  ),
  GoRoute(
    path: '/catalog',
    pageBuilder: (context, state) => CustomTransitions.fade(
      context: context,
      state: state,
      child: const CatalogScreen(),
    ),
  ),
  GoRoute(
    path: '/splash',
    pageBuilder: (context, state) => CustomTransitions.fade(
      context: context,
      state: state,
      child: const SplashScreen(),
    ),
  ),
  GoRoute(
    path: '/login',
    pageBuilder: (context, state) => CustomTransitions.slideUp(
      context: context,
      state: state,
      child: const LoginScreen(),
    ),
  ),
  GoRoute(
    path: '/forgot-password',
    pageBuilder: (context, state) => CustomTransitions.fade(
      context: context,
      state: state,
      child: const ForgotPasswordScreen(),
    ),
  ),
  GoRoute(
    path: '/home',
    pageBuilder: (context, state) => CustomTransitions.fade(
      context: context,
      state: state,
      duration: const Duration(milliseconds: 700),
      child: const HomeScreen(),
    ),
  ),
];
