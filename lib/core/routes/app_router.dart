import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// Import your existing screens
import '../../ui_view/splash_screen/splash_screen.dart';

// Import core route files
import 'route_names.dart';
import 'route_guards.dart';
import 'route_transitions.dart';
import 'route_observer.dart';
import '../network/network_guard.dart';

/// Main application router configuration
/// This is the single source of truth for all navigation
class AppRouter {
  static final AppRouteObserver _routeObserver = AppRouteObserver();
  
  static GoRouter get router => _router;

  static final GoRouter _router = GoRouter(
    initialLocation: RouteNames.splash,
    debugLogDiagnostics: true,
    observers: [_routeObserver],
    
    // Global error handling
    errorBuilder: (context, state) => ErrorScreen(error: state.error),
    
    // Redirect logic for authentication
    redirect: (context, state) async {
      return RouteRedirectHandler.determineInitialRoute(context, state);
    },
    
    // Refresh listenable (for auth state changes)
    // refreshListenable: authChangeNotifier, // TODO: Add if using ChangeNotifier
    
    // All routes
    routes: [
      // ============================================
      // 🔐 Authentication Routes
      // ============================================
      GoRoute(
        path: RouteNames.splash,
        name: 'splash',
        pageBuilder: (context, state) => RouteTransitions.fade(
          child: const SplashScreen(),
          state: state,
        ),
      ),

      GoRoute(
        path: RouteNames.login,
        name: 'login',
        pageBuilder: (context, state) => RouteTransitions.slideFromRight(
          child: const Placeholder(color: Colors.blue), // TODO: Replace with LoginScreen
          state: state,
        ),
      ),

      GoRoute(
        path: RouteNames.sendOtp,
        name: 'sendOtp',
        pageBuilder: (context, state) => RouteTransitions.slideFromRight(
          child: const Placeholder(color: Colors.green), // TODO: Replace with SendOtpScreen
          state: state,
        ),
      ),

      GoRoute(
        path: RouteNames.verifyOtp,
        name: 'verifyOtp',
        pageBuilder: (context, state) {
          final phoneNumber = state.uri.queryParameters['phone'] ?? '';
          return RouteTransitions.slideFromRight(
            child: Placeholder(
              child: Center(
                child: Text('Verify OTP for: $phoneNumber'),
              ),
            ), // TODO: VerifyOtpScreen(phoneNumber: phoneNumber)
            state: state,
          );
        },
      ),

      GoRoute(
        path: RouteNames.register,
        name: 'register',
        pageBuilder: (context, state) => RouteTransitions.slideFromRight(
          child: const Placeholder(color: Colors.orange), // TODO: Replace with RegisterScreen
          state: state,
        ),
      ),

      GoRoute(
        path: RouteNames.introduction,
        name: 'introduction',
        pageBuilder: (context, state) => RouteTransitions.fade(
          child: const Placeholder(color: Colors.purple), // TODO: Replace with IntroductionScreen
          state: state,
        ),
      ),

      // ============================================
      // 🏠 Main Navigation Routes
      // ============================================
      GoRoute(
        path: RouteNames.dashboard,
        name: 'dashboard',
        pageBuilder: (context, state) => RouteTransitions.fade(
          child: const Placeholder(color: Colors.red), // TODO: Replace with DashboardScreen
          state: state,
        ),
      ),

      GoRoute(
        path: RouteNames.profile,
        name: 'profile',
        pageBuilder: (context, state) => RouteTransitions.slideFromRight(
          child: const Placeholder(color: Colors.teal), // TODO: Replace with ProfileScreen
          state: state,
        ),
        routes: [
          GoRoute(
            path: 'edit',
            name: 'editProfile',
            pageBuilder: (context, state) => RouteTransitions.slideFromRight(
              child: const Placeholder(color: Colors.amber), // TODO: EditProfileScreen
              state: state,
            ),
          ),
        ],
      ),

      // ============================================
      // ✅ KYC Routes
      // ============================================
      GoRoute(
        path: RouteNames.kycStatus,
        name: 'kycStatus',
        pageBuilder: (context, state) => RouteTransitions.slideFromRight(
          child: const Placeholder(color: Colors.cyan), // TODO: KycStatusScreen
          state: state,
        ),
      ),

      GoRoute(
        path: RouteNames.aadharVerify,
        name: 'aadharVerify',
        pageBuilder: (context, state) => RouteTransitions.slideFromRight(
          child: const Placeholder(), // TODO: AadharVerifyScreen
          state: state,
        ),
      ),

      GoRoute(
        path: RouteNames.panVerify,
        name: 'panVerify',
        pageBuilder: (context, state) => RouteTransitions.slideFromRight(
          child: const Placeholder(), // TODO: PanVerifyScreen
          state: state,
        ),
      ),

      GoRoute(
        path: RouteNames.bankVerify,
        name: 'bankVerify',
        pageBuilder: (context, state) => RouteTransitions.slideFromRight(
          child: const Placeholder(), // TODO: BankVerifyScreen
          state: state,
        ),
      ),

      GoRoute(
        path: RouteNames.upiVerify,
        name: 'upiVerify',
        pageBuilder: (context, state) => RouteTransitions.slideFromRight(
          child: const Placeholder(), // TODO: UpiVerifyScreen
          state: state,
        ),
      ),

      // ============================================
      // 📱 Scan Routes
      // ============================================
      GoRoute(
        path: RouteNames.scanCode,
        name: 'scanCode',
        pageBuilder: (context, state) => RouteTransitions.slideFromBottom(
          child: const Placeholder(), // TODO: ScanCodeScreen
          state: state,
        ),
      ),

      GoRoute(
        path: RouteNames.scanHistory,
        name: 'scanHistory',
        pageBuilder: (context, state) => RouteTransitions.slideFromRight(
          child: const Placeholder(), // TODO: ScanHistoryScreen
          state: state,
        ),
      ),

      // ============================================
      // 🎁 Claim Routes
      // ============================================
      GoRoute(
        path: RouteNames.claimMain,
        name: 'claimMain',
        pageBuilder: (context, state) => RouteTransitions.slideFromRight(
          child: const Placeholder(), // TODO: ClaimStartMain (your existing file)
          state: state,
        ),
      ),

      GoRoute(
        path: RouteNames.claimHistory,
        name: 'claimHistory',
        pageBuilder: (context, state) => RouteTransitions.slideFromRight(
          child: const Placeholder(), // TODO: ClaimHistoryScreen
          state: state,
        ),
      ),

      GoRoute(
        path: RouteNames.claimDetails,
        name: 'claimDetails',
        pageBuilder: (context, state) {
          final claimId = state.uri.queryParameters['id'] ?? '';
          return RouteTransitions.slideFromRight(
            child: Placeholder(
              child: Center(child: Text('Claim Details: $claimId')),
            ), // TODO: ClaimDetailsScreen(claimId: claimId)
            state: state,
          );
        },
      ),

      GoRoute(
        path: RouteNames.claimSuccess,
        name: 'claimSuccess',
        pageBuilder: (context, state) => RouteTransitions.scale(
          child: const Placeholder(), // TODO: ClaimSuccessScreen
          state: state,
        ),
      ),

      // ============================================
      // 🔔 Notification Routes
      // ============================================
      GoRoute(
        path: RouteNames.notifications,
        name: 'notifications',
        pageBuilder: (context, state) => RouteTransitions.slideFromRight(
          child: const Placeholder(), // TODO: NotificationsScreen
          state: state,
        ),
      ),

      GoRoute(
        path: RouteNames.notificationDetails,
        name: 'notificationDetails',
        pageBuilder: (context, state) {
          final notificationId = state.uri.queryParameters['id'] ?? '';
          return RouteTransitions.slideFromRight(
            child: Placeholder(
              child: Center(child: Text('Notification: $notificationId')),
            ), // TODO: NotificationDetailsScreen
            state: state,
          );
        },
      ),

      // ============================================
      // 🎫 Support Routes
      // ============================================
      GoRoute(
        path: RouteNames.helpSupport,
        name: 'helpSupport',
        pageBuilder: (context, state) => RouteTransitions.slideFromRight(
          child: const Placeholder(), // TODO: HelpSupportScreen
          state: state,
        ),
      ),

      GoRoute(
        path: RouteNames.raiseTicket,
        name: 'raiseTicket',
        pageBuilder: (context, state) => RouteTransitions.slideFromBottom(
          child: const Placeholder(), // TODO: RaiseTicketScreen
          state: state,
        ),
      ),

      GoRoute(
        path: RouteNames.ticketHistory,
        name: 'ticketHistory',
        pageBuilder: (context, state) => RouteTransitions.slideFromRight(
          child: const Placeholder(), // TODO: TicketHistoryScreen
          state: state,
        ),
      ),

      GoRoute(
        path: RouteNames.contactUs,
        name: 'contactUs',
        pageBuilder: (context, state) => RouteTransitions.slideFromRight(
          child: const Placeholder(), // TODO: ContactUsScreen
          state: state,
        ),
      ),

      // ============================================
      // 🛍️ Product Routes
      // ============================================
      GoRoute(
        path: RouteNames.productCatalog,
        name: 'productCatalog',
        pageBuilder: (context, state) => RouteTransitions.slideFromRight(
          child: const Placeholder(), // TODO: ProductCatalogScreen
          state: state,
        ),
      ),

      GoRoute(
        path: RouteNames.productDetails,
        name: 'productDetails',
        pageBuilder: (context, state) {
          final productId = state.uri.queryParameters['id'] ?? '';
          return RouteTransitions.slideFromRight(
            child: Placeholder(
              child: Center(child: Text('Product: $productId')),
            ), // TODO: ProductDetailsScreen
            state: state,
          );
        },
      ),

      // ============================================
      // 👥 Referral Routes
      // ============================================
      GoRoute(
        path: RouteNames.referral,
        name: 'referral',
        pageBuilder: (context, state) => RouteTransitions.slideFromRight(
          child: const Placeholder(), // TODO: ReferralScreen
          state: state,
        ),
      ),

      GoRoute(
        path: RouteNames.referralHistory,
        name: 'referralHistory',
        pageBuilder: (context, state) => RouteTransitions.slideFromRight(
          child: const Placeholder(), // TODO: ReferralHistoryScreen
          state: state,
        ),
      ),

      // ============================================
      // 📰 Content Routes
      // ============================================
      GoRoute(
        path: RouteNames.blogs,
        name: 'blogs',
        pageBuilder: (context, state) => RouteTransitions.slideFromRight(
          child: const Placeholder(), // TODO: BlogsScreen
          state: state,
        ),
      ),

      GoRoute(
        path: RouteNames.blogDetails,
        name: 'blogDetails',
        pageBuilder: (context, state) {
          final blogId = state.uri.queryParameters['id'] ?? '';
          return RouteTransitions.slideFromRight(
            child: Placeholder(
              child: Center(child: Text('Blog: $blogId')),
            ), // TODO: BlogDetailsScreen
            state: state,
          );
        },
      ),

      GoRoute(
        path: RouteNames.topPerformer,
        name: 'topPerformer',
        pageBuilder: (context, state) => RouteTransitions.slideFromRight(
          child: const Placeholder(), // TODO: TopPerformerScreen
          state: state,
        ),
      ),

      // ============================================
      // ⚙️ Settings Routes
      // ============================================
      GoRoute(
        path: RouteNames.settings,
        name: 'settings',
        pageBuilder: (context, state) => RouteTransitions.slideFromRight(
          child: const Placeholder(), // TODO: SettingsScreen
          state: state,
        ),
      ),

      // ============================================
      // ❌ Error Routes
      // ============================================
      GoRoute(
        path: RouteNames.noInternet,
        name: 'noInternet',
        pageBuilder: (context, state) => RouteTransitions.fade(
          child: const NoInternetScreen(),
          state: state,
        ),
      ),
    ],
  );
}

// ============================================
// 📱 Error & Utility Screens
// ============================================

class ErrorScreen extends StatelessWidget {
  
  const ErrorScreen({super.key, this.error});
  final Exception? error;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                size: 100,
                color: Colors.red,
              ),
              const SizedBox(height: 24),
              Text(
                'Oops! Something went wrong',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              if (error != null) ...[
                const SizedBox(height: 16),
                Text(
                  error.toString(),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey[600],
                  ),
                ),
              ],
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: () => context.go(RouteNames.dashboard),
                icon: const Icon(Icons.home),
                label: const Text('Go to Home'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class NoInternetScreen extends StatelessWidget {
  const NoInternetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.wifi_off,
                size: 100,
                color: Colors.grey,
              ),
              const SizedBox(height: 24),
              Text(
                'No Internet Connection',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                'Please check your internet connection and try again',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: () async {
                  // Check network and retry
                  final hasInternet = await NetworkGuard.hasInternetConnection();
                  if (hasInternet && context.mounted) {
                    context.go(RouteNames.dashboard);
                  }
                },
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}