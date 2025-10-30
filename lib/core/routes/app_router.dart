import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sparepart/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:sparepart/features/auth/presentation/screens/login_screen.dart';
import 'package:sparepart/features/auth/presentation/screens/register_screen.dart';
import 'package:sparepart/features/auth/presentation/screens/verify_otp_screen.dart';
import 'package:sparepart/features/home/presentation/screens/home_screen.dart';
import 'package:sparepart/features/parts/presentation/screens/part_detail_screen.dart';
import 'package:sparepart/features/garage/presentation/screens/garage_detail_screen.dart';
import 'package:sparepart/features/cart/presentation/screens/cart_screen.dart';
import 'package:sparepart/features/profile/presentation/screens/profile_screen.dart';
import 'package:sparepart/features/profile/presentation/screens/settings_screen.dart';

class AppRouter {
  static final _rootNavigatorKey = GlobalKey<NavigatorState>();
  static final _shellNavigatorKey = GlobalKey<NavigatorState>();

  static final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/onboarding',
    routes: [
      // Onboarding Flow
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      
      // Auth Flow
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/verify-otp',
        builder: (context, state) => const VerifyOtpScreen(),
      ),
      
      // Main App Shell (Bottom Navigation)
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => MainWrapper(child: child),
        routes: [
          // Home Tab
          GoRoute(
            path: '/home',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: HomeScreen(),
            ),
          ),
          
          // Parts Tab
          GoRoute(
            path: '/parts/:id',
            builder: (context, state) {
              final partId = state.pathParameters['id']!;
              return PartDetailScreen(partId: partId);
            },
          ),
          
          // Garage Tab
          GoRoute(
            path: '/garages/:id',
            builder: (context, state) {
              final garageId = state.pathParameters['id']!;
              return GarageDetailScreen(garageId: garageId);
            },
          ),
          
          // Cart Tab
          GoRoute(
            path: '/cart',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: CartScreen(),
            ),
          ),
          
          // Profile Tab
          GoRoute(
            path: '/profile',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: ProfileScreen(),
            ),
          ),
          
          // Settings
          GoRoute(
            path: '/settings',
            builder: (context, state) => const SettingsScreen(),
          ),
        ],
      ),
      
      // Redirects
      GoRoute(
        path: '/',
        redirect: (context, state) => '/onboarding',
      ),
    ],
  );
}

class MainWrapper extends StatefulWidget {
  final Widget child;
  
  const MainWrapper({
    super.key,
    required this.child,
  });
  
  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  int _selectedIndex = 0;
  
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    
    switch (index) {
      case 0:
        GoRouter.of(context).go('/home');
        break;
      case 1:
        // This would be for a search or categories tab
        break;
      case 2:
        GoRouter.of(context).go('/cart');
        break;
      case 3:
        GoRouter.of(context).go('/profile');
        break;
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.child,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Theme.of(context).colorScheme.primary,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            activeIcon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
