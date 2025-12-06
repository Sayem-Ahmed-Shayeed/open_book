import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:open_book/features/auth/views/signup/screens/verify_email_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../home/views/home_screen.dart';
import '../../login/screens/login_screen.dart';
import '../../onboarding/screens/onboarding.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  Future<bool> _isFirstTime() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('isFirstTime') ?? true;
  }

  Future<void> _setFirstTimeFalse() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isFirstTime', false);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _isFirstTime(),
      builder: (context, firstTimeSnapshot) {
        if (firstTimeSnapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // Show onboarding for first-time users
        if (firstTimeSnapshot.data == true) {
          return Onboarding(
            onComplete: () async {
              await _setFirstTimeFalse();
              Get.offAll(() => const AuthGate());
            },
          );
        }

        // Check auth state
        return StreamBuilder<User?>(
          stream: FirebaseAuth.instance.authStateChanges(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Scaffold(
                body: Center(child: CupertinoActivityIndicator()),
              );
            }

            if (snapshot.hasError) {
              return Scaffold(
                body: Center(child: Text('Error: ${snapshot.error}')),
              );
            }

            if (snapshot.hasData) {
              final user = snapshot.data!;
              if (user.emailVerified) {
                return const HomeScreen();
              } else {
                return const VerifyEmailScreen();
              }
            }

            return const LoginScreen();
          },
        );
      },
    );
  }
}
