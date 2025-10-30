import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sparepart/features/auth/presentation/screens/login_screen.dart';
import 'package:sparepart/features/auth/presentation/screens/register_screen.dart';
import 'package:sparepart/features/auth/presentation/screens/verify_otp_screen.dart';
import 'package:sparepart/features/home/presentation/screens/home_screen.dart';
import 'package:sparepart/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:sparepart/features/profile/presentation/screens/profile_screen.dart';

class AppRoutes {
  // Route names
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String verifyOtp = '/verify-otp';
  static const String forgotPassword = '/forgot-password';
  static const String resetPassword = '/reset-password';
  static const String home = '/home';
  static const String profile = '/profile';
  
  // GoRouter configuration
  static final GoRouter router = GoRouter(
    initialLocation: splash,
    routes: [
      // Splash screen
      GoRoute(
        path: splash,
        builder: (context, state) => const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
      ),
      
      // Onboarding
      GoRoute(
        path: onboarding,
        pageBuilder: (context, state) => const MaterialPage(
          child: OnboardingScreen(),
        ),
      ),
      
      // Auth
      GoRoute(
        path: login,
        pageBuilder: (context, state) => const MaterialPage(
          child: LoginScreen(),
        ),
      ),
      
      GoRoute(
        path: register,
        pageBuilder: (context, state) => const MaterialPage(
          child: RegisterScreen(),
        ),
      ),
      
      GoRoute(
        path: verifyOtp,
        pageBuilder: (context, state) => const MaterialPage(
          child: VerifyOtpScreen(),
        ),
      ),
      
      // Main App
      GoRoute(
        path: home,
        pageBuilder: (context, state) => const MaterialPage(
          child: HomeScreen(),
        ),
      ),
      
      // Profile
      GoRoute(
        path: profile,
        pageBuilder: (context, state) => const MaterialPage(
          child: ProfileScreen(),
        ),
      ),
    ],
    errorPageBuilder: (context, state) => MaterialPage(
      key: state.pageKey,
      child: Scaffold(
        body: Center(
          child: Text('Error: ${state.error}'),
        ),
      ),
    ),
    redirect: (context, state) {
      // Add your authentication logic here
      final isLoggedIn = false; // Replace with your auth check
      
      final isAuthRoute = [
        login,
        register,
        forgotPassword,
        resetPassword,
      ].contains(state.uri.path);
      
      if (!isLoggedIn && !isAuthRoute) {
        return login;
      }
      
      // If user is logged in and tries to access auth routes, redirect to home
      if (isLoggedIn && isAuthRoute) {
        return home;
      }
      
      // No redirect
      return null;
    },
  );
  
  // Helper methods for navigation
  static void goToLogin(BuildContext context) => context.go(login);
  static void goToRegister(BuildContext context) => context.go(register);
  static void goToHome(BuildContext context) => context.go(home);
  static void goToProfile(BuildContext context) => context.go(profile);
  static void goToVerifyOtp(BuildContext context, {required String email}) => 
      context.go(verifyOtp, extra: email);
  static void goToForgotPassword(BuildContext context) => 
      context.go(forgotPassword);
}
