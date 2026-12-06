import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:lingua_leap/l10n/app_localizations.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import '../../../custom_widgets/loader_until.dart';
import '../../../services/purchase_service.dart';
import '../../auth/services/user_service.dart';

class PaywallScreen extends StatefulWidget {
  const PaywallScreen({super.key});

  @override
  State<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends State<PaywallScreen> {
  Offerings? _offerings;
  bool _isConfigured = false;

  @override
  void initState() {
    super.initState();
    _isConfigured = PurchaseService.isConfigured;
    if (_isConfigured) {
      _fetchOfferings();
    }
  }

  Future<void> _fetchOfferings() async {
    try {
      final offerings = await Purchases.getOfferings();
      if (offerings.current != null && mounted) {
        setState(() => _offerings = offerings);
      } else {
        debugPrint("Offerings are empty or no current offering set.");
      }
    } catch (e) {
      debugPrint("Error fetching offerings: $e");
      // Handle the error state here so the UI can stop loading
    }
  }

  Future<void> _purchasePackage(Package package) async {
    try {
      final l10n = AppLocalizations.of(context)!;

      // Perform purchase with loader
      final PurchaseResult? purchaseResult = await showLoaderUntil(
        context,
        Purchases.purchase(PurchaseParams.package(package)),
        message: l10n.loading,
      );

      // Extract customerInfo
      final CustomerInfo customerInfo = purchaseResult!.customerInfo;
      // Check if the user is now premium and handle navigation
      if (customerInfo.entitlements.all["premium"]?.isActive == true) {
        final uid = FirebaseAuth.instance.currentUser?.uid;
        if (uid != null) {
          await UserService().updateSubscriptionStatus(uid, 'premium');
        }
        if (mounted) {
          ShadToaster.of(context).show(
            ShadToast(title: Text(l10n.purchaseStatus),description: Text(l10n.purchaseSuccessful),
            backgroundColor: Colors.green.shade100,)
          );
          Navigator.of(context).pop();
        }
      }else{
        final uid = FirebaseAuth.instance.currentUser?.uid;
        if (uid != null) {
          await UserService().updateSubscriptionStatus(uid, 'free');
        }
      }
    } catch (e) {
      if (mounted) {
        ShadToaster.of(context).show(
            ShadToast(description: Text("Error: $e"),
              backgroundColor: Colors.redAccent.shade100,)
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (!_isConfigured) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.goPremium)),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Text(
              l10n.billingUnavailable,
              textAlign: TextAlign.center,
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.goPremium)),
      body: _offerings == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
        padding: const EdgeInsets.all(16.0),
        children: _offerings!.current!.availablePackages.map((package) {
          return Card(
            child: Material(
              color: Colors.transparent,
              child: ListTile(
                title: Text(package.storeProduct.title),
                subtitle: Text(package.storeProduct.description),
                trailing: Text(package.storeProduct.priceString),
                onTap: () => _purchasePackage(package),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}