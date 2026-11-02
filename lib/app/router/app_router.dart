import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../constants/app_constants.dart';
import '../../screens/Auth/view/auth_screen.dart';
import '../../screens/Auth/view/registration_screen.dart';
import '../../screens/find items/view/find_items_screen.dart';
import '../../screens/find items/view/finding_scanner_screen.dart';
import '../../screens/find items/view/finding_task_completed_screen.dart';
import '../../screens/find items/view/finding_summary_screen.dart';
import '../../screens/home/view/home_screen.dart';

/// Bridges a [Stream] to a [Listenable] so [GoRouter] can react reactively to auth changes.
class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen(
      (dynamic _) => notifyListeners(),
    );
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

class MyAppRouter {
  MyAppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: Supabase.instance.client.auth.currentSession != null
        ? HomeScreen.router
        : LoginScreen.router,
    refreshListenable: GoRouterRefreshStream(
      Supabase.instance.client.auth.onAuthStateChange,
    ),
    redirect: (BuildContext context, GoRouterState state) {
      final session = Supabase.instance.client.auth.currentSession;
      final bool isLoggedIn = session != null;
      final String currentLocation = state.matchedLocation;

      final bool isAuthRoute = currentLocation == LoginScreen.router ||
          currentLocation == RegistrationScreen.router;

      // 1. If user is not authenticated and trying to navigate to a protected screen (e.g. HomeScreen),
      // redirect them immediately to LoginScreen.
      if (!isLoggedIn && !isAuthRoute) {
        return LoginScreen.router;
      }

      // 2. If user is already authenticated and visits LoginScreen or RegistrationScreen,
      // keep them on HomeScreen without asking to log in again.
      if (isLoggedIn && isAuthRoute) {
        return HomeScreen.router;
      }

      // Otherwise, allow standard navigation.
      return null;
    },
    routes: [
      GoRoute(
        name: LoginScreen.router,
        path: LoginScreen.router,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        name: RegistrationScreen.router,
        path: RegistrationScreen.router,
        builder: (context, state) => const RegistrationScreen(),
      ),
      GoRoute(
        name: HomeScreen.router,
        path: HomeScreen.router,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        name: FindItemsScreen.router,
        path: FindItemsScreen.router,
        builder: (context, state) => const FindItemsScreen(),
      ),
      GoRoute(
        name: FindingScannerScreen.router,
        path: FindingScannerScreen.router,
        builder: (context, state) => const FindingScannerScreen(),
      ),
      GoRoute(
        name: FindingTaskCompletedScreen.router,
        path: FindingTaskCompletedScreen.router,
        builder: (context, state) => const FindingTaskCompletedScreen(),
      ),
      GoRoute(
        name: FindingSummaryScreen.router,
        path: FindingSummaryScreen.router,
        builder: (context, state) => const FindingSummaryScreen(),
      ),
    ],
  );
}
