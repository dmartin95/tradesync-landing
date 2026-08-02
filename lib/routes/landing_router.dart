import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../screens/home_screen.dart';
import '../screens/features_screen.dart';
import '../screens/pricing_screen.dart';
import '../screens/about_screen.dart';
import '../screens/contact_screen.dart';
import '../screens/login_screen.dart';
import '../screens/signup_screen.dart';

final GoRouter landingRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      pageBuilder: (context, state) => _page(state, const HomeScreen()),
    ),
    GoRoute(
      path: '/features',
      pageBuilder: (context, state) => _page(state, const FeaturesScreen()),
    ),
    GoRoute(
      path: '/pricing',
      pageBuilder: (context, state) => _page(state, const PricingScreen()),
    ),
    GoRoute(
      path: '/about',
      pageBuilder: (context, state) => _page(state, const AboutScreen()),
    ),
    GoRoute(
      path: '/contact',
      pageBuilder: (context, state) => _page(state, const ContactScreen()),
    ),
    GoRoute(
      path: '/login',
      pageBuilder: (context, state) => _page(state, const LoginScreen()),
    ),
    GoRoute(
      path: '/signup',
      pageBuilder: (context, state) => _page(state, const SignupScreen()),
    ),
  ],
);

CustomTransitionPage<void> _page(GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (context, animation, _, child) {
      return FadeTransition(
        opacity: CurveTween(curve: Curves.easeIn).animate(animation),
        child: child,
      );
    },
    transitionDuration: const Duration(milliseconds: 200),
  );
}
