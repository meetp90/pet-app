import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../features/auth/providers/auth_provider.dart';
import '../features/auth/screens/splash_screen.dart';
import '../features/auth/screens/intro_screen.dart';
import '../features/auth/screens/signup_screen.dart';
import '../features/auth/screens/otp_screen.dart';
import '../features/home/screens/home_screen.dart';
import '../features/pet_onboarding/screens/basic_info_screen.dart';
import '../features/pet_onboarding/screens/size_select_screen.dart';
import '../features/pet_onboarding/screens/weight_slider_screen.dart';
import '../features/pet_onboarding/screens/health_info_screen.dart';
import '../features/pet_onboarding/screens/personality_screen.dart';
import '../features/pet_onboarding/screens/completion_screen.dart';
import '../features/pet_profile/screens/pet_profile_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateChangesProvider);

  return GoRouter(
    debugLogDiagnostics: true,
    initialLocation: '/',
    redirect: (BuildContext context, GoRouterState state) {
      final isGoingToSplash = state.uri.path == '/';
      final isGoingToAuth = state.uri.path == '/intro' ||
          state.uri.path == '/signup' ||
          state.uri.path == '/otp';

      return authState.when(
        data: (user) {
          if (user != null) {
            // User is authenticated
            if (isGoingToSplash || isGoingToAuth) {
              return '/home';
            }
            return null; // Stay where they are
          } else {
            // User is not authenticated
            if (isGoingToSplash) {
              return '/intro';
            }
            if (state.uri.path.startsWith('/home') ||
                state.uri.path.startsWith('/pet-onboarding') ||
                state.uri.path.startsWith('/pet/')) {
              return '/intro';
            }
            return null;
          }
        },
        loading: () => '/',
        error: (_, __) => '/intro',
      );
    },
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/intro',
        builder: (context, state) => const IntroScreen(),
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: '/otp',
        builder: (context, state) => const OTPScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/pet-onboarding/basic',
        builder: (context, state) => const BasicInfoScreen(),
      ),
      GoRoute(
        path: '/pet-onboarding/size-select',
        builder: (context, state) => const SizeSelectScreen(),
      ),
      GoRoute(
        path: '/pet-onboarding/weight',
        builder: (context, state) => const WeightSliderScreen(),
      ),
      GoRoute(
        path: '/pet-onboarding/health',
        builder: (context, state) => const HealthInfoScreen(),
      ),
      GoRoute(
        path: '/pet-onboarding/personality',
        builder: (context, state) => const PersonalityScreen(),
      ),
      GoRoute(
        path: '/pet-onboarding/done',
        builder: (context, state) => const CompletionScreen(),
      ),
      GoRoute(
        path: '/pet/:id',
        builder: (context, state) {
          final petId = state.pathParameters['id']!;
          return PetProfileScreen(petId: petId);
        },
      ),
    ],
  );
});
