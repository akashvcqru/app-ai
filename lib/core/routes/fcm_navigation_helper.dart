import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../utils/app_logger.dart';
import 'route_guards.dart';
import 'route_names.dart';

/// Helper class for handling FCM notifications and navigation
class FCMNavigationHelper {
  factory FCMNavigationHelper() => _instance;
  FCMNavigationHelper._internal();
  static final FCMNavigationHelper _instance = FCMNavigationHelper._internal();

  final AppLogger _logger = AppLogger();
  BuildContext? _context;

  /// Initialize FCM and set up listeners
  Future<void> initialize(BuildContext context) async {
    _context = context;
    
    // Request permission
    await _requestPermission();
    
    // Get FCM token
    await _getFCMToken();
    
    // Listen to foreground messages
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);
    
    // Listen to background messages (when app is terminated)
    FirebaseMessaging.onMessageOpenedApp.listen(_handleBackgroundMessage);
    
    // Check if app was opened from a terminated state via notification
    final initialMessage = await FirebaseMessaging.instance.getInitialMessage();
    if (initialMessage != null) {
      _handleBackgroundMessage(initialMessage);
    }
  }

  /// Request FCM permission
  Future<void> _requestPermission() async {
    try {
      final messaging = FirebaseMessaging.instance;
      
      final settings = await messaging.requestPermission(
        announcement: false,
      );

      _logger.info('🔔 FCM Permission: ${settings.authorizationStatus}');
    } catch (e) {
      _logger.error('❌ Error requesting FCM permission', e);
    }
  }

  /// Get FCM token
  Future<String?> _getFCMToken() async {
    try {
      final token = await FirebaseMessaging.instance.getToken();
      _logger.info('🔑 FCM Token: $token');
      
      // TODO: Send token to your backend
      // await _sendTokenToBackend(token);
      
      return token;
    } catch (e) {
      _logger.error('❌ Error getting FCM token', e);
      return null;
    }
  }

  /// Handle foreground notification (when app is open)
  void _handleForegroundMessage(RemoteMessage message) {
    _logger.info('📨 Foreground Message Received');
    _logger.info('   Title: ${message.notification?.title}');
    _logger.info('   Body: ${message.notification?.body}');
    _logger.info('   Data: ${message.data}');

    // Show in-app notification dialog
    if (_context != null && _context!.mounted) {
      _showNotificationDialog(
        title: message.notification?.title ?? 'Notification',
        body: message.notification?.body ?? '',
        data: message.data,
      );
    }
  }

  /// Handle background notification (when app is in background or terminated)
  Future<void> _handleBackgroundMessage(RemoteMessage message) async {
    _logger.info('📨 Background Message Opened');
    _logger.info('   Title: ${message.notification?.title}');
    _logger.info('   Body: ${message.notification?.body}');
    _logger.info('   Data: ${message.data}');

    // Check if user is authenticated
    final isAuth = await AuthGuard.isAuthenticated();
    
    if (!isAuth) {
      _logger.warning('⚠️ User not authenticated - redirecting to login');
      if (_context != null && _context!.mounted) {
        _context!.go(RouteNames.login);
      }
      return;
    }

    // Navigate based on notification data
    if (_context != null && _context!.mounted) {
      final route = RouteRedirectHandler.handleNotificationRoute(message.data);
      if (route != null) {
        _logger.info('🔗 Navigating to: $route');
        _context!.go(route);
      }
    }
  }

  /// Show in-app notification dialog
  void _showNotificationDialog({
    required String title,
    required String body,
    required Map<String, dynamic> data,
  }) {
    if (_context == null || !_context!.mounted) return;

    showDialog(
      context: _context!,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(body),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Dismiss'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              final route = RouteRedirectHandler.handleNotificationRoute(data);
              if (route != null) {
                context.go(route);
              }
            },
            child: const Text('View'),
          ),
        ],
      ),
    );
  }

  /// Subscribe to topic
  Future<void> subscribeToTopic(String topic) async {
    try {
      await FirebaseMessaging.instance.subscribeToTopic(topic);
      _logger.info('✅ Subscribed to topic: $topic');
    } catch (e) {
      _logger.error('❌ Error subscribing to topic: $topic', e);
    }
  }

  /// Unsubscribe from topic
  Future<void> unsubscribeFromTopic(String topic) async {
    try {
      await FirebaseMessaging.instance.unsubscribeFromTopic(topic);
      _logger.info('✅ Unsubscribed from topic: $topic');
    } catch (e) {
      _logger.error('❌ Error unsubscribing from topic: $topic', e);
    }
  }

  /// Update context (call this when navigating)
  void updateContext(BuildContext context) {
    _context = context;
  }
}