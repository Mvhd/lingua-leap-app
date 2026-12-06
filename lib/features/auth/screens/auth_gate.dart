import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:lingua_leap/features/auth/screens/login_screen.dart';
import '../../core/screens/main_screen.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  // Check if the user is logged in
  Stream<User?> checkAuthState(){
    return FirebaseAuth.instance.authStateChanges();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: checkAuthState(),
      builder: (context, snapshot) {
        // Show loading while connection state is waiting
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(
                strokeWidth: 2,
              ),
            ),
          );
        }
        
        // User is not logged in
        if (!snapshot.hasData || snapshot.data == null) {
          return const LoginScreen();
        }

        // User is logged in. 
        // Note: MainScreen will initialize its own data listeners.
        return const MainScreen();
      },
    );
  }
}