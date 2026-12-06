import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import '../features/auth/services/user_service.dart';

class PurchaseService {
  // TODO: Replace with your actual public keys from RevenueCat
  static const String _appleApiKey = String.fromEnvironment('REVENUE_CAT_APPLE_KEY');
  static const String _googleApiKey = String.fromEnvironment('REVENUE_CAT_GOOGLE_KEY');

  static bool _isConfigured = false;
  static bool get isConfigured => _isConfigured;

  static Future<void> initialize() async {
    // 🛡️ Safety Check: Don't initialize if keys are missing
    if (_googleApiKey.isEmpty || _appleApiKey.isEmpty) {
      debugPrint("REVENUECAT WARNING: RevenueCat is NOT configured. Please provide REVENUE_CAT_GOOGLE_KEY and REVENUE_CAT_APPLE_KEY");
      return;
    }

    try {
      await Purchases.setLogLevel(LogLevel.debug);

      late PurchasesConfiguration configuration;
      if (defaultTargetPlatform == TargetPlatform.android) {
        configuration = PurchasesConfiguration(_googleApiKey);
      } else if (defaultTargetPlatform == TargetPlatform.iOS) {
        configuration = PurchasesConfiguration(_appleApiKey);
      } else {
        return; // Not a supported platform
      }
      await Purchases.configure(configuration);
      _isConfigured = true;
      debugPrint("RevenueCat initialized successfully.");

      // Initial sync of subscription status
      await syncSubscriptionStatus();

      // Listen for customer info changes (e.g. expiration while app is running)
      Purchases.addCustomerInfoUpdateListener((customerInfo) async {
        await _handleCustomerInfoUpdate(customerInfo);
      });

    } catch (e) {
      debugPrint("Error initializing RevenueCat: $e");
    }
  }

  static Future<void> syncSubscriptionStatus() async {
    if (!_isConfigured) return;
    try {
      final customerInfo = await Purchases.getCustomerInfo();
      await _handleCustomerInfoUpdate(customerInfo);
    } catch (e) {
      debugPrint("Error syncing subscription status: $e");
    }
  }

  static Future<void> _handleCustomerInfoUpdate(CustomerInfo customerInfo) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    final isActive = customerInfo.entitlements.all["premium"]?.isActive == true;
    final newStatus = isActive ? 'premium' : 'free';

    // Get current profile to avoid unnecessary writes
    final userService = UserService();
    final profile = await userService.getUserProfile(uid);
    
    if (profile != null && profile.subscriptionStatus != newStatus) {
      await userService.updateSubscriptionStatus(uid, newStatus);
    }
  }
}