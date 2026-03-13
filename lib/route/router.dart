import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_gor/app_state.dart';
import 'package:flutter_gor/pages/home/home_shell.dart';
import 'package:flutter_gor/pages/login_page.dart';
import 'package:flutter_gor/pages/onboarding_page.dart';
import 'package:go_router/go_router.dart';

part 'router.g.dart';

@TypedGoRoute<LoginRoute>(path: '/login')
class LoginRoute extends GoRouteData with $LoginRoute {
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const LoginPage();
  }
}

@TypedGoRoute<OnboardingRoute>(path: '/onboarding')
class OnboardingRoute extends GoRouteData with $OnboardingRoute {
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const OnboardingPage();
  }
}

@TypedGoRoute<HomeRoute>(path: '/')
class HomeRoute extends GoRouteData with $HomeRoute {
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const HomeShell();
  }

  @override
  FutureOr<String?> redirect(BuildContext context, GoRouterState state) {
    return AppState.instance.isLoggedIn ? null : '/login';
  }
}
