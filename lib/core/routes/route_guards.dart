import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../res/api_url/api_url.dart';
import '../../res/shared_preferences.dart';
import 'route_names.dart';

/// Auth Guard - Adapted for your Consumer ID based authentication
class AuthGuard {
  /// Check if user is authenticated
  /// In your system: User is authenticated if they have Consumer ID and Mobile Number
  static Future<bool> isAuthenticated() async {
    try {
      // Method 1: Check using your SharedPrefHelper
      final consumerId = await SharedPrefHelper().get('M_Consumerid');
      final mobileNumber = await SharedPrefHelper().get('MobileNumber');

      // User is authenticated if:
      // 1. Consumer ID exists and is not empty
      // 2. Mobile number exists
      if (consumerId != null &&
          consumerId.toString().isNotEmpty &&
          mobileNumber != null &&
          mobileNumber.toString().isNotEmpty) {
        return true;
      }

      // Fallback: Check standard SharedPreferences keys
      final prefs = await SharedPreferences.getInstance();
      final altConsumerId = prefs.getString('M_Consumerid');
      final altMobile = prefs.getString('MobileNumber');

      if (altConsumerId != null &&
          altConsumerId.isNotEmpty &&
          altMobile != null &&
          altMobile.isNotEmpty) {
        return true;
      }

      return false;
    } catch (e) {
      // ignore: avoid_print
      print('❌ AuthGuard.isAuthenticated error: $e');
      return false;
    }
  }

  /// Get Consumer ID (Your primary user identifier)
  static Future<String?> getConsumerId() async {
    try {
      final consumerId = await SharedPrefHelper().get('M_Consumerid');
      return consumerId?.toString();
    } catch (e) {
      // ignore: avoid_print
      print('❌ Error getting Consumer ID: $e');
      return null;
    }
  }

  /// Get Mobile Number
  static Future<String?> getMobileNumber() async {
    try {
      // Check primary key
      var mobile = await SharedPrefHelper().get('MobileNumber');

      // Fallback to alternative key
      if (mobile == null || mobile.toString().isEmpty) {
        mobile = await SharedPrefHelper().get('mobile');
      }

      return mobile?.toString();
    } catch (e) {
      // ignore: avoid_print
      print('❌ Error getting Mobile Number: $e');
      return null;
    }
  }

  /// Get Company ID (Hardcoded but can be retrieved)
  static Future<String> getCompanyId() async {
    try {
      final compId = await SharedPrefHelper().get('Comp_ID');
      return compId?.toString() ?? AppUrl.compId;
    } catch (e) {
      return AppUrl.compId;
    }
  }

  /// Get User Name
  static Future<String?> getUserName() async {
    try {
      final name = await SharedPrefHelper().get('Name');
      return name?.toString();
    } catch (e) {
      return null;
    }
  }

  /// Get User ID
  static Future<String?> getUserId() async {
    try {
      final userId = await SharedPrefHelper().get('User_ID');
      return userId?.toString();
    } catch (e) {
      return null;
    }
  }

  /// Get User Type
  static Future<String?> getUserType() async {
    try {
      final userType = await SharedPrefHelper().get('userType');
      return userType?.toString();
    } catch (e) {
      return null;
    }
  }

  /// Get Verify Status
  static Future<bool> getVerifyStatus() async {
    try {
      final verify = await SharedPrefHelper().getWithDefault('Verify', false);
      return verify ?? false;
    } catch (e) {
      return false;
    }
  }

  /// Clear all authentication data
  static Future<void> clearAuth() async {
    try {
      // Clear using your SharedPrefHelper
      await SharedPrefHelper().remove('M_Consumerid');
      await SharedPrefHelper().remove('MobileNumber');
      await SharedPrefHelper().remove('mobile');
      await SharedPrefHelper().remove('User_ID');
      await SharedPrefHelper().remove('Name');
      await SharedPrefHelper().remove('Verify');
      await SharedPrefHelper().remove('userType');

      // Clear standard SharedPreferences as backup
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();

      // ignore: avoid_print
      print('✅ All authentication data cleared');
    } catch (e) {
      // ignore: avoid_print
      print('❌ Error clearing auth data: $e');
    }
  }

  /// Save authentication data after OTP verification
  static Future<void> saveAuth({
    required String consumerId,
    required String mobileNumber,
    String? userId,
    String? userName,
    String? userType,
    bool verify = true,
  }) async {
    try {
      // Save to your SharedPrefHelper
      await SharedPrefHelper().save('M_Consumerid', consumerId);
      await SharedPrefHelper().save('MobileNumber', mobileNumber);
      await SharedPrefHelper().save('mobile', mobileNumber); // Alternative key
      await SharedPrefHelper().save('Verify', verify);

      if (userId != null) {
        await SharedPrefHelper().save('User_ID', userId);
      }

      if (userName != null) {
        await SharedPrefHelper().save('Name', userName);
      }

      if (userType != null) {
        await SharedPrefHelper().save('userType', userType);
      }

      // Save company ID
      await SharedPrefHelper().save('Comp_ID', AppUrl.compId);

      // ignore: avoid_print
      print('✅ Authentication data saved successfully');

      // ignore: avoid_print
      print('   Consumer ID: $consumerId');

      // ignore: avoid_print
      print('   Mobile: $mobileNumber');

      // ignore: avoid_print
      print('   User Type: $userType');
    } catch (e) {
      // ignore: avoid_print
      print('❌ Error saving auth data: $e');
    }
  }

  /// Check if user profile is complete (for registration check)
  static Future<bool> isProfileComplete() async {
    try {
      final consumerId = await getConsumerId();
      final mobile = await getMobileNumber();
      final userId = await getUserId();

      // Profile is complete if user has Consumer ID, Mobile, and User ID
      return consumerId != null &&
          consumerId.isNotEmpty &&
          mobile != null &&
          mobile.isNotEmpty &&
          userId != null &&
          userId.isNotEmpty;
    } catch (e) {
      return false;
    }
  }
}

/// KYC Guard - Checks if user has completed KYC
class KycGuard {
  static Future<bool> isKycCompleted() async {
    try {
      // Check KYC status from your shared preferences
      final kycStatus = await SharedPrefHelper().get('Ekyc_status');

      if (kycStatus == null) return false;

      // In your system, KYC status might be stored as string or int
      final status = kycStatus.toString();
      return status == '1' ||
          status.toLowerCase() == 'completed' ||
          status.toLowerCase() == 'approved';
    } catch (e) {
      // ignore: avoid_print
      print('❌ Error checking KYC status: $e');
      return false;
    }
  }

  static Future<String?> getKycStatus() async {
    try {
      final kycStatus = await SharedPrefHelper().get('Ekyc_status');
      return kycStatus?.toString();
    } catch (e) {
      return null;
    }
  }

  static Future<void> setKycStatus(String status) async {
    try {
      await SharedPrefHelper().save('Ekyc_status', status);
    } catch (e) {
      // ignore: avoid_print
      print('❌ Error setting KYC status: $e');
    }
  }
}

/// Onboarding Guard - Checks if user has seen introduction slides
class OnboardingGuard {
  static Future<bool> hasSeenOnboarding() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getBool('has_seen_onboarding') ??
          prefs.getBool('onboarding_completed') ??
          false;
    } catch (e) {
      return false;
    }
  }

  static Future<void> markOnboardingAsSeen() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('has_seen_onboarding', true);
      await prefs.setBool('onboarding_completed', true);

      // ignore: avoid_print
      print('✅ Onboarding marked as seen');
    } catch (e) {
      // ignore: avoid_print
      print('❌ Error marking onboarding: $e');
    }
  }

  static Future<void> resetOnboarding() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('has_seen_onboarding');
      await prefs.remove('onboarding_completed');
    } catch (e) {
      // ignore: avoid_print
      print('❌ Error resetting onboarding: $e');
    }
  }
}

/// Company Settings Guard - Checks if company data is loaded
class CompanyGuard {
  static Future<bool> hasCompanyData() async {
    try {
      // Check if company-specific data is loaded
      final companyName = await SharedPrefHelper().get('CompanyName');

      return companyName != null && companyName.toString().isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  static Future<String?> getCompanyName() async {
    try {
      final name = await SharedPrefHelper().get('CompanyName');
      return name?.toString();
    } catch (e) {
      return null;
    }
  }
}

/// Route Redirect Handler - Adapted for your authentication flow
class RouteRedirectHandler {
  /// Determines where to redirect based on authentication state
  static Future<String?> determineInitialRoute(
    BuildContext context,
    GoRouterState state,
  ) async {
    final currentPath = state.matchedLocation;

    // ignore: avoid_print
    print('🔍 Route Guard - Current Path: $currentPath');

    // Public routes (no authentication required)
    final publicRoutes = [
      RouteNames.splash,
      RouteNames.introduction,
      RouteNames.login,
      RouteNames.sendOtp,
      RouteNames.verifyOtp,
      RouteNames.register,
      RouteNames.noInternet,
      RouteNames.error,
    ];

    // Check if current route is public
    final isPublicRoute = publicRoutes.any(currentPath.startsWith);

    // Special handling for splash screen
    if (currentPath == '/' || currentPath == RouteNames.splash) {
      // Check if company data is loaded
      final hasCompanyData = await CompanyGuard.hasCompanyData();

      if (!hasCompanyData) {
        // ignore: avoid_print
        print('📊 No company data - staying on splash');
        return null; // Stay on splash to load company data
      }

      // Check if onboarding is needed
      final hasSeenOnboarding = await OnboardingGuard.hasSeenOnboarding();

      if (!hasSeenOnboarding) {
        // ignore: avoid_print
        print('👋 Redirecting to introduction');
        return RouteNames.introduction;
      }

      // Check if user is authenticated
      final isAuth = await AuthGuard.isAuthenticated();

      if (isAuth) {
        // ignore: avoid_print
        print('✅ User authenticated - redirecting to dashboard');
        return RouteNames.dashboard;
      } else {
        // ignore: avoid_print
        print('❌ User not authenticated - redirecting to login');
        return RouteNames.login;
      }
    }

    // Check authentication for protected routes
    final isAuth = await AuthGuard.isAuthenticated();

    // ignore: avoid_print
    print('🔐 Authentication Status: $isAuth');

    if (!isAuth) {
      // User is NOT authenticated
      if (isPublicRoute) {
        // ignore: avoid_print
        print('✅ Allowing access to public route');
        return null; // Allow access to public routes
      }

      // ignore: avoid_print
      print('❌ Redirecting to login - user not authenticated');
      return RouteNames.login; // Redirect to login
    }

    // User IS authenticated

    // Check if user profile is complete (not in registration)
    final isProfileComplete = await AuthGuard.isProfileComplete();

    if (!isProfileComplete && currentPath != RouteNames.register) {
      // ignore: avoid_print
      print('📝 Profile incomplete - redirecting to registration');
      return RouteNames.register;
    }

    // If trying to access auth pages while logged in, redirect to dashboard
    if (isPublicRoute &&
        currentPath != RouteNames.introduction &&
        currentPath != RouteNames.splash) {
      // ignore: avoid_print
      print('🏠 Already logged in - redirecting to dashboard');
      return RouteNames.dashboard;
    }

    // Check onboarding (optional)
    final hasSeenOnboarding = await OnboardingGuard.hasSeenOnboarding();
    if (!hasSeenOnboarding && currentPath != RouteNames.introduction) {
      // ignore: avoid_print
      print('👋 Redirecting to introduction');
      return RouteNames.introduction;
    }

    // ignore: avoid_print
    print('✅ Allowing navigation to: $currentPath');
    return null; // Allow navigation
  }

  /// Handle FCM notification navigation
  static String? handleNotificationRoute(Map<String, dynamic> data) {
    final type =
        data['type'] as String? ??
        data['notification_type'] as String? ??
        data['notificationType'] as String?;

    final id =
        data['id'] as String? ??
        data['notification_id'] as String? ??
        data['notificationId'] as String?;

    if (type == null) {
      return RouteNames.notifications;
    }

    switch (type.toLowerCase()) {
      case 'claim':
      case 'gift':
        return id != null
            ? '${RouteNames.claimDetails}?id=$id'
            : RouteNames.claimMain;

      case 'notification':
      case 'alert':
        return id != null
            ? '${RouteNames.notificationDetails}?id=$id'
            : RouteNames.notifications;

      case 'ticket':
      case 'support':
        return id != null
            ? '${RouteNames.ticketDetails}?id=$id'
            : RouteNames.ticketHistory;

      case 'product':
      case 'catalog':
        return id != null
            ? '${RouteNames.productDetails}?id=$id'
            : RouteNames.productCatalog;

      case 'blog':
      case 'article':
        return id != null
            ? '${RouteNames.blogDetails}?id=$id'
            : RouteNames.blogs;

      case 'scan':
      case 'code':
        return RouteNames.scanCode;

      case 'kyc':
        return RouteNames.kycStatus;

      case 'profile':
        return RouteNames.profile;

      default:
        return RouteNames.notifications;
    }
  }

  /// Handle deep links
  static String? handleDeepLink(Uri uri) {
    final path = uri.path;
    final queryParams = uri.queryParameters;

    if (path.contains('claim')) {
      final claimId =
          queryParams['id'] ??
          (uri.pathSegments.isNotEmpty ? uri.pathSegments.last : '');
      return claimId.isNotEmpty
          ? '${RouteNames.claimDetails}?id=$claimId'
          : RouteNames.claimMain;
    }

    if (path.contains('product')) {
      final productId =
          queryParams['id'] ??
          (uri.pathSegments.isNotEmpty ? uri.pathSegments.last : '');
      return productId.isNotEmpty
          ? '${RouteNames.productDetails}?id=$productId'
          : RouteNames.productCatalog;
    }

    if (path.contains('ticket')) {
      final ticketId =
          queryParams['id'] ??
          (uri.pathSegments.isNotEmpty ? uri.pathSegments.last : '');
      return ticketId.isNotEmpty
          ? '${RouteNames.ticketDetails}?id=$ticketId'
          : RouteNames.ticketHistory;
    }

    if (path.contains('notification')) {
      final notificationId =
          queryParams['id'] ??
          (uri.pathSegments.isNotEmpty ? uri.pathSegments.last : '');
      return notificationId.isNotEmpty
          ? '${RouteNames.notificationDetails}?id=$notificationId'
          : RouteNames.notifications;
    }

    return RouteNames.dashboard;
  }
}

/// Session Manager - Helper for session management
class SessionManager {
  /// Check if session is valid (24-hour session)
  static Future<bool> isSessionValid() async {
    final isAuth = await AuthGuard.isAuthenticated();
    if (!isAuth) return false;

    try {
      final prefs = await SharedPreferences.getInstance();
      final sessionTime = prefs.getInt('session_time');

      if (sessionTime != null) {
        final now = DateTime.now().millisecondsSinceEpoch;
        final sessionDuration = const Duration(
          days: 1,
        ).inMilliseconds; // 24 hours

        if (now - sessionTime > sessionDuration) {
          // ignore: avoid_print
          print('⏰ Session expired - clearing auth');
          await AuthGuard.clearAuth();
          return false;
        }
      } else {
        // No session time recorded, set it now
        await updateSessionTime();
      }

      return true;
    } catch (e) {
      // ignore: avoid_print
      print('❌ Error checking session validity: $e');
      return false;
    }
  }

  /// Update session time
  static Future<void> updateSessionTime() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt('session_time', DateTime.now().millisecondsSinceEpoch);

      // ignore: avoid_print
      print('✅ Session time updated');
    } catch (e) {
      // ignore: avoid_print
      print('❌ Error updating session time: $e');
    }
  }

  /// Clear session
  static Future<void> clearSession() async {
    try {
      await AuthGuard.clearAuth();
      await KycGuard.setKycStatus('');
      await OnboardingGuard.resetOnboarding();

      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('session_time');

      // ignore: avoid_print
      print('✅ Session cleared completely');
    } catch (e) {
      // ignore: avoid_print
      print('❌ Error clearing session: $e');
    }
  }

  /// Get session info
  static Future<Map<String, dynamic>> getSessionInfo() async {
    return {
      'consumer_id': await AuthGuard.getConsumerId(),
      'mobile_number': await AuthGuard.getMobileNumber(),
      'user_name': await AuthGuard.getUserName(),
      'user_type': await AuthGuard.getUserType(),
      'company_id': await AuthGuard.getCompanyId(),
      'is_authenticated': await AuthGuard.isAuthenticated(),
      'is_profile_complete': await AuthGuard.isProfileComplete(),
      'kyc_completed': await KycGuard.isKycCompleted(),
      'session_valid': await isSessionValid(),
    };
  }
}
