import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/activity.dart';
import '../screens/activity_detail_screen.dart';
import '../screens/auth_screen.dart';
import '../screens/home_shell.dart';
import '../screens/onboarding_screen.dart';
import '../screens/splash_screen.dart';
import '../state/app_cubit.dart';
import '../state/auth_form_cubit.dart';
import 'go_router_refresh_stream.dart';

class AppRouter {
  static GoRouter build(AppCubit appCubit) {
    return GoRouter(
      initialLocation: '/splash',
      refreshListenable: GoRouterRefreshStream(appCubit.stream),
      redirect: (context, state) {
        final appState = appCubit.state;
        final location = state.uri.toString();

        if (!appState.initialized) {
          return location == '/splash' ? null : '/splash';
        }

        if (!appState.onboardingSeen) {
          return location == '/onboarding' ? null : '/onboarding';
        }

        if (!appState.isAuthenticated) {
          return location == '/auth' ? null : '/auth';
        }

        if (location == '/splash' ||
            location == '/onboarding' ||
            location == '/auth') {
          return '/home';
        }

        return null;
      },
      routes: [
        GoRoute(
          path: '/splash',
          builder: (_, __) => const SplashScreen(),
        ),
        GoRoute(
          path: '/onboarding',
          builder: (_, __) => const OnboardingScreen(),
        ),
        GoRoute(
          path: '/auth',
          builder: (context, __) => BlocProvider(
            create: (_) => AuthFormCubit(client: Supabase.instance.client),
            child: const AuthScreen(),
          ),
        ),
        GoRoute(
          path: '/home',
          builder: (_, __) => const HomeShell(),
        ),
        GoRoute(
          path: '/activity',
          builder: (context, state) {
            final activity = state.extra as Activity;
            return ActivityDetailScreen(activity: activity);
          },
        ),
      ],
    );
  }
}
