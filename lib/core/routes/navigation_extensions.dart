import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'route_names.dart';

/// Extension methods for easier navigation
extension NavigationExtensions on BuildContext {
  // ============================================
  // 🔐 Authentication Navigation
  // ============================================
  
  void goToLogin() => go(RouteNames.login);
  
  void goToSendOtp() => go(RouteNames.sendOtp);
  
  void goToVerifyOtp(String phoneNumber) {
    go('${RouteNames.verifyOtp}?phone=$phoneNumber');
  }
  
  void goToRegister() => go(RouteNames.register);
  
  void goToIntroduction() => go(RouteNames.introduction);

  // ============================================
  // 🏠 Main Navigation
  // ============================================
  
  void goToDashboard() => go(RouteNames.dashboard);
  
  void goToProfile() => go(RouteNames.profile);
  
  void goToEditProfile() => go(RouteNames.editProfile);

  // ============================================
  // ✅ KYC Navigation
  // ============================================
  
  void goToKycStatus() => go(RouteNames.kycStatus);
  
  void goToAadharVerify() => go(RouteNames.aadharVerify);
  
  void goToPanVerify() => go(RouteNames.panVerify);
  
  void goToBankVerify() => go(RouteNames.bankVerify);
  
  void goToUpiVerify() => go(RouteNames.upiVerify);

  // ============================================
  // 📱 Scan Navigation
  // ============================================
  
  void goToScanCode() => go(RouteNames.scanCode);
  
  void goToScanHistory() => go(RouteNames.scanHistory);

  // ============================================
  // 🎁 Claim Navigation
  // ============================================
  
  void goToClaimMain() => go(RouteNames.claimMain);
  
  void goToGiftList() => go(RouteNames.giftList);
  
  void goToClaimHistory() => go(RouteNames.claimHistory);
  
  void goToClaimDetails(String claimId) {
    go('${RouteNames.claimDetails}?id=$claimId');
  }
  
  void goToClaimSuccess() => go(RouteNames.claimSuccess);

  // ============================================
  // 🔔 Notification Navigation
  // ============================================
  
  void goToNotifications() => go(RouteNames.notifications);
  
  void goToNotificationDetails(String notificationId) {
    go('${RouteNames.notificationDetails}?id=$notificationId');
  }

  // ============================================
  // 🎫 Support Navigation
  // ============================================
  
  void goToHelpSupport() => go(RouteNames.helpSupport);
  
  void goToRaiseTicket() => go(RouteNames.raiseTicket);
  
  void goToTicketHistory() => go(RouteNames.ticketHistory);
  
  void goToContactUs() => go(RouteNames.contactUs);

  // ============================================
  // 🛍️ Product Navigation
  // ============================================
  
  void goToProductCatalog() => go(RouteNames.productCatalog);
  
  void goToProductDetails(String productId) {
    go('${RouteNames.productDetails}?id=$productId');
  }

  // ============================================
  // 👥 Referral Navigation
  // ============================================
  
  void goToReferral() => go(RouteNames.referral);
  
  void goToReferralHistory() => go(RouteNames.referralHistory);

  // ============================================
  // 📰 Content Navigation
  // ============================================
  
  void goToBlogs() => go(RouteNames.blogs);
  
  void gotoBlogDetails(String blogId) {
    go('${RouteNames.blogDetails}?id=$blogId');
  }
  
  void goToTopPerformer() => go(RouteNames.topPerformer);

  // ============================================
  // ⚙️ Settings Navigation
  // ============================================
  
  void goToSettings() => go(RouteNames.settings);

  // ============================================
  // ❌ Error Navigation
  // ============================================
  
  void goToNoInternet() => go(RouteNames.noInternet);
  
  void goToError() => go(RouteNames.error);

  // ============================================
  // 🔙 Back Navigation
  // ============================================
  
  /// Safe pop - only pops if can pop
  void safePop() {
    if (canPop()) {
      pop();
    } else {
      goToDashboard();
    }
  }
  
  /// Pop until route
  void popUntilRoute(String routeName) {
    while (canPop() && GoRouterState.of(this).matchedLocation != routeName) {
      pop();
    }
  }
}

/// Extension for query parameters
extension GoRouterStateExtensions on GoRouterState {
  /// Get query parameter safely
  String? getQueryParam(String key) {
    return uri.queryParameters[key];
  }
  
  /// Get query parameter with default value
  String getQueryParamOrDefault(String key, String defaultValue) {
    return uri.queryParameters[key] ?? defaultValue;
  }
  
  /// Get all query parameters
  Map<String, String> get allQueryParams => uri.queryParameters;
}