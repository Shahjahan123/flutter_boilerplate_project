import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:waitfree_tdm/presentation/onboarding/onboarding_screen.dart';
import 'package:waitfree_tdm/presentation/auth/login_screen.dart';
import 'package:waitfree_tdm/presentation/patient/home/patient_home_screen.dart';
import 'package:waitfree_tdm/presentation/doctor/dashboard/doctor_dashboard_screen.dart';
import 'package:waitfree_tdm/presentation/assistant/dashboard/assistant_dashboard_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/onboarding',
    routes: [
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/patient',
        builder: (context, state) => const PatientHomeScreen(),
      ),
      GoRoute(
        path: '/doctor',
        builder: (context, state) => const DoctorDashboardScreen(),
      ),
      GoRoute(
        path: '/assistant',
        builder: (context, state) => const AssistantDashboardScreen(),
      ),
    ],
  );
});
