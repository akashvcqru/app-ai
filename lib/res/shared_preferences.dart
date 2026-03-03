import 'package:shared_preferences/shared_preferences.dart';

/// Shared Preferences Helper - Wrapper around SharedPreferences for easier usage
class SharedPrefHelper {
  static SharedPreferences? _prefs;

  /// Initialize SharedPreferences (call once at app startup)
  static Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  /// Ensure preferences are initialized
  static Future<SharedPreferences> _getInstance() async {
    _prefs ??= await SharedPreferences.getInstance();
    return _prefs!;
  }

  /// Save a value to SharedPreferences
  Future<bool> save(String key, dynamic value) async {
    final prefs = await _getInstance();
    try {
      if (value is String) {
        return await prefs.setString(key, value);
      } else if (value is int) {
        return await prefs.setInt(key, value);
      } else if (value is double) {
        return await prefs.setDouble(key, value);
      } else if (value is bool) {
        return await prefs.setBool(key, value);
      } else if (value is List<String>) {
        return await prefs.setStringList(key, value);
      }
      return false;
    } catch (e) {
      // ignore: avoid_print
      print('Error saving preference $key: $e');
      return false;
    }
  }

  /// Get a value from SharedPreferences
  Future<dynamic> get(String key) async {
    final prefs = await _getInstance();
    try {
      return prefs.get(key);
    } catch (e) {
      // ignore: avoid_print
      print('Error getting preference $key: $e');
      return null;
    }
  }

  /// Get a String value
  Future<String?> getString(String key) async {
    final prefs = await _getInstance();
    return prefs.getString(key);
  }

  /// Get an int value
  Future<int?> getInt(String key) async {
    final prefs = await _getInstance();
    return prefs.getInt(key);
  }

  /// Get a double value
  Future<double?> getDouble(String key) async {
    final prefs = await _getInstance();
    return prefs.getDouble(key);
  }

  /// Get a bool value
  Future<bool?> getBool(String key) async {
    final prefs = await _getInstance();
    return prefs.getBool(key);
  }

  /// Get a List<String> value
  Future<List<String>?> getStringList(String key) async {
    final prefs = await _getInstance();
    return prefs.getStringList(key);
  }

  /// Get a value with default
  Future<dynamic> getWithDefault(String key, dynamic defaultValue) async {
    final prefs = await _getInstance();
    try {
      final value = prefs.get(key);
      return value ?? defaultValue;
    } catch (e) {
      // ignore: avoid_print
      print('Error getting preference $key with default: $e');
      return defaultValue;
    }
  }

  /// Remove a value from SharedPreferences
  Future<bool> remove(String key) async {
    final prefs = await _getInstance();
    try {
      return await prefs.remove(key);
    } catch (e) {
      // ignore: avoid_print
      print('Error removing preference $key: $e');
      return false;
    }
  }

  /// Clear all SharedPreferences
  Future<bool> clear() async {
    final prefs = await _getInstance();
    try {
      return await prefs.clear();
    } catch (e) {
      // ignore: avoid_print
      print('Error clearing preferences: $e');
      return false;
    }
  }

  /// Check if a key exists
  Future<bool> containsKey(String key) async {
    final prefs = await _getInstance();
    return prefs.containsKey(key);
  }

  /// Get all keys
  Future<Set<String>> getKeys() async {
    final prefs = await _getInstance();
    return prefs.getKeys();
  }
}
