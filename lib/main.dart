import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'package:sparepart/core/config/supabase_config.dart';
import 'package:sparepart/core/constants/app_constants.dart';
import 'package:sparepart/routes/app_routes.dart';
import 'package:sparepart/core/theme/app_theme.dart';
import 'package:sparepart/core/services/notification_service.dart';
import 'package:sparepart/core/services/location_service.dart';
import 'package:sparepart/core/services/supabase_service.dart';
import 'package:sparepart/features/auth/providers/auth_provider.dart';
import 'package:sparepart/features/cart/providers/cart_provider.dart';
import 'package:sparepart/features/garage/providers/garage_provider.dart';
import 'package:sparepart/features/parts/providers/parts_provider.dart';

Future<void> main() async {
  // Ensure Flutter is initialized
  WidgetsFlutterBinding.ensureInitialized();
  
  // Load environment variables
  await dotenv.load(fileName: ".env");
  
  // Initialize Supabase
  await SupabaseConfig.init();
  
  // Initialize services
  await NotificationService().init();
  final locationService = LocationService();
  final supabaseService = SupabaseService();
  
  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  
  // Initialize providers
  final authProvider = AuthProvider();
  final cartProvider = CartProvider(supabaseService.client);
  final partsProvider = PartsProvider();
  final garageProvider = GarageProvider();

  // Check for existing session and load initial data if authenticated
  if (supabaseService.isSignedIn) {
    try {
      await Future.wait([
        // Auth state and profile are loaded in AuthProvider._init()
        partsProvider.loadParts(),
        garageProvider.loadGarage(),
        cartProvider.loadCart(),
      ]);
    } catch (e) {
      debugPrint('Error loading initial data: $e');
    }
  }

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthProvider>.value(value: authProvider),
        ChangeNotifierProvider<CartProvider>.value(value: cartProvider),
        ChangeNotifierProvider<PartsProvider>.value(value: partsProvider),
        ChangeNotifierProvider<GarageProvider>.value(value: garageProvider),
        Provider<LocationService>.value(value: locationService),
        Provider<SupabaseService>.value(value: supabaseService),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: dotenv.get('APP_NAME', fallback: 'SparePart'),
      debugShowCheckedModeBanner: dotenv.get('APP_ENV') != 'production',
      theme: AppTheme.lightTheme,
      themeMode: ThemeMode.system,
      routerConfig: AppRoutes.router,
      builder: (context, child) {
        return Overlay(
          initialEntries: [
            OverlayEntry(
              builder: (context) => child!,
            ),
          ],
        );
      },
    );
  }
}

// Home page is now managed by the router
