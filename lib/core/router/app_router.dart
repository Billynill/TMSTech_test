import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../presentation/screens/onboarding_screen.dart';
import '../../presentation/screens/paywall_screen.dart';
import '../../presentation/screens/home_screen.dart';
import '../../presentation/screens/splash_screen.dart';
import '../../data/repositories/subscription_repository_impl.dart';

class AppRouter {
  static final SubscriptionRepositoryImpl _subscriptionRepository =
      SubscriptionRepositoryImpl();

  static Future<String> _redirect(
    BuildContext context,
    GoRouterState state,
  ) async {
    final isSubscribed = await _subscriptionRepository.hasSubscription();
    final isSplash = state.uri.path == '/';
    final isOnboarding = state.uri.path == '/onboarding';
    final isPaywall = state.uri.path == '/paywall';

    if (isSplash) {
      return isSubscribed ? '/home' : '/onboarding';
    }

    if (isSubscribed && (isOnboarding || isPaywall)) {
      return '/home';
    }

    return state.uri.path;
  }

  static final GoRouter router = GoRouter(
    initialLocation: '/',
    redirect: _redirect,
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashScreen()),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/paywall',
        builder: (context, state) => const PaywallScreen(),
      ),
      GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
    ],
  );
}
