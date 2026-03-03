import 'package:flutter/material.dart';

/// Splash Screen Provider - Manages splash screen state
class SplashScreenProvider extends ChangeNotifier {
  bool _isLoading = true;

  bool get isLoading => _isLoading;

  /// Set loading state
  void setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  /// Complete splash screen initialization
  void completeSplash() {
    _isLoading = false;
    notifyListeners();
  }
}
