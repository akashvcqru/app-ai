import 'package:flutter/material.dart';
import '../utils/app_logger.dart';

/// Custom route observer for tracking navigation events
/// Useful for analytics, debugging, and monitoring user navigation
class AppRouteObserver extends NavigatorObserver {
  final AppLogger _logger = AppLogger();

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    
    final routeName = route.settings.name ?? 'Unknown';
    final previousRouteName = previousRoute?.settings.name ?? 'None';
    
    _logger.info('📍 Navigation: Pushed to "$routeName" from "$previousRouteName"');
    
    // TODO: Track screen view in Firebase Analytics
    // _trackScreenView(routeName);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);
    
    final routeName = route.settings.name ?? 'Unknown';
    final previousRouteName = previousRoute?.settings.name ?? 'None';
    
    _logger.info('📍 Navigation: Popped from "$routeName" to "$previousRouteName"');
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didRemove(route, previousRoute);
    
    final routeName = route.settings.name ?? 'Unknown';
    
    _logger.info('📍 Navigation: Removed "$routeName"');
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    
    final newRouteName = newRoute?.settings.name ?? 'Unknown';
    final oldRouteName = oldRoute?.settings.name ?? 'Unknown';
    
    _logger.info('📍 Navigation: Replaced "$oldRouteName" with "$newRouteName"');
  }

}