import 'package:flutter/material.dart';

/// Splash Screen Widget
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // App Logo or Icon
            const Icon(Icons.flutter_dash, size: 80, color: Colors.blue),
            const SizedBox(height: 20),
            // App Name
            Text(
              'Your App Name',
              style: Theme.of(
                context,
              ).textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
            // Loading Indicator
            const CircularProgressIndicator(),
            const SizedBox(height: 20),
            // Loading Text
            Text('Loading...', style: Theme.of(context).textTheme.labelMedium),
          ],
        ),
      ),
    );
  }
}
