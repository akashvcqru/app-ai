import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Import core
import 'core/routes/app_router.dart';
import 'core/routes/fcm_navigation_helper.dart';
import 'core/utils/app_logger.dart';
// Import utilities
import 'res/shared_preferences.dart';
// Import your existing providers (keep them for now during migration)
import 'providers_of_app/splash_screen_provider/splash_screen_provider.dart';
// ... import other providers

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize SharedPreferences
  await SharedPrefHelper.init();

  // Initialize Firebase
  await Firebase.initializeApp();

  // Initialize logger
  final logger = AppLogger();
  logger.info('🚀 App Starting...');

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _fcmHelper = FCMNavigationHelper();

  @override
  void initState() {
    super.initState();
    // Initialize FCM after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fcmHelper.initialize(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Keep your existing providers during migration
        ChangeNotifierProvider(create: (_) => SplashScreenProvider()),
        // ... add other existing providers
      ],
      child: MaterialApp.router(
        title: 'Your App Name',
        debugShowCheckedModeBanner: false,

        // Use GoRouter
        routerConfig: AppRouter.router,

        // Theme
        theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),

        // Builder to update FCM context
        builder: (context, child) {
          _fcmHelper.updateContext(context);
          return child ?? const SizedBox.shrink();
        },
      ),
    );
  }
}
