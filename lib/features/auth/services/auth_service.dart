import 'dart:async';
import 'dart:math';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:lingua_leap/features/auth/services/user_service.dart';
import 'package:lingua_leap/services/purchase_service.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'dart:convert';
import 'package:crypto/crypto.dart';

class AuthService {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final UserService _userService = UserService(); // Instantiate UserService

  bool _isGoogleSignInInitialized = false;

  Future<void> _ensureGoogleSignInInitialized() async {
    if (!_isGoogleSignInInitialized) {
      await GoogleSignIn.instance.initialize();
      _isGoogleSignInInitialized = true;
    }
  }

  /// Generates a random nonce to prevent replay attacks.
  String _generateNonce([int length = 32]) {
    const charset = '0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz';
    final random = Random.secure();
    return List.generate(length, (index) => charset[random.nextInt(charset.length)]).join();
  }

  /// Returns the sha256 hash of [input] in hex string form.
  String _sha256ofString(String input) {
    final bytes = utf8.encode(input);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  /// Signs in a user with Apple.
  Future<UserCredential?> signInWithApple() async {
    try {
      if (kIsWeb) {
        // ✅ Web: Use Firebase Auth Apple Provider (popup)
        final appleProvider = AppleAuthProvider();
        appleProvider.addScope('email');
        appleProvider.addScope('name');

        final userCredential = await _firebaseAuth.signInWithPopup(appleProvider);

        if (userCredential.additionalUserInfo?.isNewUser == true) {
          await _userService.createUserDocument(
            userCredential.user!,
            userCredential.user?.displayName,
          );
        }

        if (PurchaseService.isConfigured) {
          await Purchases.logIn(userCredential.user!.uid);
        }
        return userCredential;
      }

      final rawNonce = _generateNonce();
      final nonce = _sha256ofString(rawNonce);

      // Apple Sign In on Android requires different configuration (Web Redirect)
      // If you're on Android, ensure you've set up the serviceIdentifier and redirectUri.
      final appleCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
        nonce: nonce,
      );

      final AuthCredential credential = OAuthProvider('apple.com').credential(
        idToken: appleCredential.identityToken,
        rawNonce: rawNonce,
      );

      final UserCredential userCredential = await _firebaseAuth.signInWithCredential(credential);

      // Check if the user is new. If so, create their document.
      if (userCredential.additionalUserInfo?.isNewUser == true) {
        String? displayName;
        if (appleCredential.givenName != null || appleCredential.familyName != null) {
          displayName = '${appleCredential.givenName ?? ''} ${appleCredential.familyName ?? ''}'.trim();
        }
        await _userService.createUserDocument(userCredential.user!, displayName);
      }

      // sign in to RevenueCat
      if (PurchaseService.isConfigured) {
        await Purchases.logIn(userCredential.user!.uid);
      }
      return userCredential;
    } on SignInWithAppleAuthorizationException catch (e) {
      debugPrint("Apple Sign In Authorization Exception: code=${e.code}, message=${e.message}");
      if (e.code == AuthorizationErrorCode.canceled) {
        return null;
      }
      if (e.toString().contains('settings') || e.toString().contains('Account') || e.toString().contains('iCloud')) {
        throw Exception("Please sign in to your Apple account in your device settings to use Sign in with Apple.");
      }
      throw Exception("Apple Sign In failed. Please try again.");
    } on FirebaseAuthException catch (e) {
      debugPrint("Firebase Auth Exception on Apple Sign In: \n${e.code} - ${e.message}");
      if (e.code == 'operation-not-allowed' || (e.message != null && e.message!.contains('disabled'))) {
        throw Exception("Apple Sign In is disabled in Firebase Console for project 'lingua-leap-dd0a5'. Please enable Apple under Firebase Console > Authentication > Sign-in method.");
      }
      throw Exception(e.message ?? "Firebase Auth error occurred.");
    } catch (e) {
      debugPrint("Error during Apple Sign In: \n$e");
      if (e is SignInWithAppleAuthorizationException && e.code == AuthorizationErrorCode.canceled) {
        return null;
      }
      if (e.toString().contains('canceled') || e.toString().contains('1000')) {
        return null;
      }
      if (e.toString().contains('not-configured')) {
        throw Exception("Apple Sign In is not configured for this platform. If you're on Android, ensure you've set up the Service ID and Redirect URI in Firebase and Apple Developer portal.");
      }
      if (e.toString().contains('sign into your Apple Account') || e.toString().contains('settings') || e.toString().contains('Account')) {
        throw Exception("Please sign in to your Apple account in your device settings to use Sign in with Apple.");
      }
      throw Exception("Apple Sign In failed. Please try again.");
    }
  }

  /// Signs in a user with Google.
  ///
  /// Triggers the Google Sign-In popup. If successful, it uses the obtained
  /// Google credential to sign the user into Firebase.
  /// Returns the Firebase [UserCredential] on success or null if the user cancels.
  Future<UserCredential?> signInWithGoogle() async {
    try {
      if (kIsWeb) {
        // ✅ Web: Use Firebase popup login
        GoogleAuthProvider googleProvider = GoogleAuthProvider();

        googleProvider.setCustomParameters({
          'login_hint': 'user@example.com',
        });

        return await _firebaseAuth.signInWithPopup(googleProvider);
      } else {
        // ✅ Android / iOS: Use google_sign_in package
        await _ensureGoogleSignInInitialized();

        final GoogleSignInAccount googleUser;
        try {
          googleUser = await GoogleSignIn.instance.authenticate();
        } on GoogleSignInException catch (e) {
          if (e.code == GoogleSignInExceptionCode.canceled) {
            debugPrint("Google Sign-In was canceled by the user.");
            return null;
          }
          rethrow;
        }

        final GoogleSignInAuthentication googleAuth = googleUser.authentication;

        // In google_sign_in 7.x, accessToken is requested via the authorizationClient.
        // We request the 'email' scope to satisfy the requirement that scopes cannot be empty.
        final GoogleSignInClientAuthorization auth =
            await googleUser.authorizationClient.authorizeScopes(['email']);

        final OAuthCredential credential = GoogleAuthProvider.credential(
          accessToken: auth.accessToken,
          idToken: googleAuth.idToken,
        );

        final UserCredential userCredential = await _firebaseAuth.signInWithCredential(credential);

        //👀 Check if the user is new. If so, create their document.
        if (userCredential.additionalUserInfo?.isNewUser == true) {
          debugPrint("New user detected from Google Sign-In. Creating User's document...");
          await _userService.createUserDocument(userCredential.user!, null); // Name comes from Google profile
        }
        // ** End check for new user **

        //sign in to RevenueCat
        if (PurchaseService.isConfigured) {
          try {
            await Purchases.logIn(userCredential.user!.uid);
          } catch (e) {
            debugPrint("RevenueCat Login Error (non-fatal): $e");
            // We don't want to fail the whole sign-in just because of RevenueCat
          }
        }
        return userCredential;
      }
    } on FirebaseAuthException catch (e) {
      debugPrint("Firebase Auth Exception on Google Sign In: \n${e.message}");
      throw Exception(e.message);
    } catch (e) {
      debugPrint("An error occurred during Google Sign In: \n$e");
      throw Exception("Google Sign In failed: ${e.toString()}");
    }
  }

  /// ❤️Signs up a new user with email and password.
  Future<UserCredential?> signUpWithEmail(String email, String password, String displayName) async {
    try {
      UserCredential userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      // 2. IMPORTANT: If Auth user creation is successful, create the Firestore document
      if (userCredential.user != null) {
        try {
          // THIS IS THE LINKING STEP:
          // Using the UID from the newly created Auth user to create a document in Firestore.
          await _userService.createUserDocument(userCredential.user!, displayName);
          debugPrint("Firestore document created for \n${userCredential.user!.uid}");
        } catch (e) {
          debugPrint("CRITICAL: Failed to create Firestore document for \n${userCredential.user!.uid}: $e");
          rethrow; 
        }
      }

      return userCredential;
    } on FirebaseAuthException catch (e) {
      debugPrint("Firebase Auth Exception on Sign Up: \n${e.message}");
      throw Exception(e.message);
    }
  }

  /// ❤️Signs in an existing user with email and password.
  Future<UserCredential?> signInWithEmail(String email, String password) async {
    try {
      UserCredential userCredential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      // ** Log in to RevenueCat **
      if (PurchaseService.isConfigured) {
        await Purchases.logIn(userCredential.user!.uid);
      }
      return userCredential;

    } on FirebaseAuthException catch (e) {
      debugPrint("Firebase Auth Exception on Sign In: \n${e.message}");
      throw Exception(e.message);
    }
  }

  ///🥳 Sends a password reset link to the given email.
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      debugPrint("Firebase Auth Exception on Password Reset: \n ${e.message}");
      throw Exception(e.message);
    }
  }

  ///✌️ Signs the current user out from Firebase, Google, and RevenueCat.
  /// Returns true if sign-out is successful, otherwise false.
  Future<bool> signOut() async {
    try {
      // Small delay to allow loader animation to start
      await Future.delayed(const Duration(milliseconds: 200));

      // 1. Sign out from Firebase first to trigger authStateChanges as soon as possible
      await _firebaseAuth.signOut();

      // 2. Perform other cleanups in the background or with individual try-catches
      // so they don't block the main sign-out process if they hang or fail.
      
      // Cleanup Google Sign-In
      if (!kIsWeb) {
        try {
          await _ensureGoogleSignInInitialized();
          await GoogleSignIn.instance.signOut().timeout(const Duration(seconds: 3));
        } catch (e) {
          debugPrint("Google Sign-Out error (non-fatal): $e");
        }
      }

      // Cleanup RevenueCat
      if (PurchaseService.isConfigured) {
        try {
          if (!await Purchases.isAnonymous) {
            await Purchases.logOut().timeout(const Duration(seconds: 3));
          }
        } catch (e) {
          debugPrint("RevenueCat Sign-Out error (non-fatal): $e");
        }
      }

      debugPrint("User signed out successfully.");
      return true;
    } catch (e) {
      debugPrint("An error occurred during sign out:\n $e");
      // Even if it fails, we should try one last time to clear Firebase auth locally
      try {
        await _firebaseAuth.signOut();
      } catch (_) {}
      return false;
    }
  }
}
