/// App Logger - Logging utility for debugging and production
class AppLogger {
  /// Log info level message
  void info(String message) {
    // ignore: avoid_print
    print('[INFO] $message');
  }

  /// Log debug level message
  void debug(String message) {
    // ignore: avoid_print
    print('[DEBUG] $message');
  }

  /// Log warning level message
  void warning(String message) {
    // ignore: avoid_print
    print('[WARNING] $message');
  }

  /// Log error level message
  void error(String message, [dynamic error, StackTrace? stackTrace]) {
    // ignore: avoid_print
    print('[ERROR] $message');
    if (error != null) {
      // ignore: avoid_print
      print('Error: $error');
    }
    if (stackTrace != null) {
      // ignore: avoid_print
      print('StackTrace: $stackTrace');
    }
  }

  /// Log success message
  void success(String message) {
    // ignore: avoid_print
    print('[SUCCESS] ✅ $message');
  }
}
