import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:clean_arc/features/authentication/presentation/pages/account_setup_page.dart';
import 'package:clean_arc/features/authentication/presentation/pages/dashboard_page.dart';
import 'package:clean_arc/features/authentication/presentation/pages/login_page.dart';
import 'package:clean_arc/features/authentication/presentation/pages/signup_page.dart';
import 'package:clean_arc/features/authentication/presentation/pages/splash_page.dart';

final GoRouter appRouter = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const SplashPage();
      },
    ),
    GoRoute(
      path: '/login',
      builder: (BuildContext context, GoRouterState state) {
        return const LoginPage();
      },
    ),
    GoRoute(
      path: '/signup',
      builder: (BuildContext context, GoRouterState state) {
        return const SignupPage();
      },
    ),
    GoRoute(
      path: '/account_setup',
      builder: (BuildContext context, GoRouterState state) {
        return const AccountSetupPage();
      },
    ),
    GoRoute(
      path: '/dashboard',
      builder: (BuildContext context, GoRouterState state) {
        return const DashboardPage();
      },
    ),
  ],
);
