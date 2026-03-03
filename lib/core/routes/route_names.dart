/// Central place for all route names in the app
/// This prevents typos and makes refactoring easier
class RouteNames {
  // Private constructor to prevent instantiation
  RouteNames._();

  // ============================================
  // 🔐 Authentication Routes
  // ============================================
  static const String splash = '/';
  static const String login = '/login';
  static const String sendOtp = '/send-otp';
  static const String verifyOtp = '/verify-otp';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String introduction = '/introduction';

  // ============================================
  // 🏠 Main Navigation Routes
  // ============================================
  static const String dashboard = '/dashboard';
  static const String home = '/home';
  static const String profile = '/profile';
  static const String editProfile = '/profile/edit';
  static const String updateUserName = '/profile/update-username';
  static const String updateProfilePic = '/profile/update-picture';

  // ============================================
  // ✅ KYC Routes
  // ============================================
  static const String kycStatus = '/kyc/status';
  static const String kycDetails = '/kyc/details';
  static const String aadharVerify = '/kyc/aadhar-verify';
  static const String panVerify = '/kyc/pan-verify';
  static const String bankVerify = '/kyc/bank-verify';
  static const String upiVerify = '/kyc/upi-verify';

  // ============================================
  // 📱 Scan & Code Routes
  // ============================================
  static const String scanCode = '/scan';
  static const String scanHistory = '/scan/history';
  static const String codeDetails = '/scan/details';

  // ============================================
  // 🎁 Claim & Gift Routes
  // ============================================
  static const String claimMain = '/claim';
  static const String giftList = '/claim/gifts';
  static const String claimHistory = '/claim/history';
  static const String claimDealerHistory = '/claim/dealer-history';
  static const String claimDetails = '/claim/details';
  static const String claimSuccess = '/claim/success';

  // ============================================
  // 🛍️ Product Routes
  // ============================================
  static const String productCatalog = '/products';
  static const String productDetails = '/products/details';
  static const String brochure = '/brochure';

  // ============================================
  // 🎫 Ticket & Support Routes
  // ============================================
  static const String helpSupport = '/help';
  static const String helpFaq = '/help/faq';
  static const String raiseTicket = '/ticket/raise';
  static const String ticketHistory = '/ticket/history';
  static const String ticketDetails = '/ticket/details';
  static const String contactUs = '/contact-us';

  // ============================================
  // 🔔 Notification Routes
  // ============================================
  static const String notifications = '/notifications';
  static const String notificationDetails = '/notifications/details';

  // ============================================
  // 👥 Referral Routes
  // ============================================
  static const String referral = '/referral';
  static const String referralHistory = '/referral/history';
  static const String referralContent = '/referral/content';

  // ============================================
  // 📰 Content Routes
  // ============================================
  static const String blogs = '/blogs';
  static const String blogDetails = '/blogs/details';
  static const String topPerformer = '/top-performer';

  // ============================================
  // ⚙️ Settings Routes
  // ============================================
  static const String settings = '/settings';
  static const String brandSettings = '/settings/brand';
  static const String socialMedia = '/settings/social-media';

  // ============================================
  // 🏷️ Brand Routes
  // ============================================
  static const String brandList = '/brands';
  static const String brandDetails = '/brands/details';

  // ============================================
  // ❌ Error Routes
  // ============================================
  static const String notFound = '/404';
  static const String error = '/error';
  static const String maintenance = '/maintenance';
  static const String noInternet = '/no-internet';

  // ============================================
  // 🔗 Deep Link Routes (from FCM)
  // ============================================
  static const String deepLinkHandler = '/deep-link';
}

/// Route paths for deep linking
class DeepLinkPaths {
  DeepLinkPaths._();

  static const String claimPath = 'claim';
  static const String notificationPath = 'notification';
  static const String productPath = 'product';
  static const String ticketPath = 'ticket';
  static const String blogPath = 'blog';
}