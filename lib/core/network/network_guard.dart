import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

/// Network Guard - Manages network connectivity checks
class NetworkGuard {
  static final _connectivity = Connectivity();
  static final _internetChecker = InternetConnectionChecker.instance;

  /// Check if device has internet connection
  static Future<bool> hasInternetConnection() async {
    try {
      // First check connectivity status
      final connectivityResult = await _connectivity.checkConnectivity();

      if (connectivityResult.isEmpty) {
        return false;
      }

      // Then check actual internet connection
      return await _internetChecker.hasConnection;
    } catch (e) {
      return false;
    }
  }

  /// Get current connectivity status
  static Future<List<ConnectivityResult>> getConnectivityStatus() async {
    try {
      return await _connectivity.checkConnectivity();
    } catch (e) {
      return [];
    }
  }

  /// Check if device is online (has both connectivity and internet)
  static Future<bool> isOnline() async {
    return await hasInternetConnection();
  }

  /// Stream to listen to connectivity changes
  static Stream<List<ConnectivityResult>> get onConnectivityChanged =>
      _connectivity.onConnectivityChanged;
}
