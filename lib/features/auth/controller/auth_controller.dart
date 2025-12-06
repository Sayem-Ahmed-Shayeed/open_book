// lib/features/auth/controller/auth_controller.dart
import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:open_book/features/auth/models/user.dart';
import 'package:open_book/utils/device/device_utility.dart';

import '../../../utils/helpers/helper_functions.dart';
import '../views/login/screens/login_screen.dart';
import '../views/signup/screens/auth_gate.dart';
import '../views/signup/screens/success_page.dart';
import '../views/signup/screens/verify_email_screen.dart';

class AuthController extends GetxController {
  static AuthController get instance => Get.find();

  final auth = FirebaseAuth.instance;
  final firestore = FirebaseFirestore.instance;

  final isLoading = false.obs;
  final isVerifyingEmail = false.obs;
  final isResendingEmail = false.obs;
  final isResettingPassword = false.obs;
  final checkBoxStatus = false.obs;
  final rememberMe = false.obs;
  final passwordVisible = false.obs;

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final userEmailController = TextEditingController();
  final userPasswordController = TextEditingController();
  final userConfirmPasswordController = TextEditingController();
  final resetEmailController = TextEditingController();

  Timer? _emailVerificationTimer;

  @override
  void onClose() {
    _emailVerificationTimer?.cancel();
    firstNameController.dispose();
    lastNameController.dispose();
    userEmailController.dispose();
    userPasswordController.dispose();
    userConfirmPasswordController.dispose();
    resetEmailController.dispose();
    super.onClose();
  }

  // Start listening for email verification
  void startEmailVerificationCheck() {
    _emailVerificationTimer?.cancel();
    _emailVerificationTimer = Timer.periodic(const Duration(seconds: 1), (
      timer,
    ) async {
      await checkEmailVerified();
    });
  }

  // Stop listening for email verification
  void stopEmailVerificationCheck() {
    _emailVerificationTimer?.cancel();
  }

  // Check if email is verified
  Future<void> checkEmailVerified() async {
    try {
      await auth.currentUser?.reload();
      final user = auth.currentUser;

      if (user != null && user.emailVerified) {
        stopEmailVerificationCheck();
        Get.offAll(() => const EmailVerifiedSuccessScreen());
      }
    } catch (e) {}
  }

  // Login
  Future<void> login({required UUser user}) async {
    try {
      isLoading.value = true;
      MyDeviceUtils.hideKeyboard(Get.context!);

      await auth.signInWithEmailAndPassword(
        email: user.userEmail,
        password: user.userPassword,
      );

      isLoading.value = false;

      final currentUser = auth.currentUser;
      if (currentUser != null && !currentUser.emailVerified) {
        Get.offAll(() => const VerifyEmailScreen());
      }
      Get.offAll(() => const AuthGate());
    } on FirebaseAuthException catch (e) {
      isLoading.value = false;
      Get.snackbar(
        'Login Failed',
        MyHelperFunctions.getAuthErrorMessage(e),
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      isLoading.value = false;
      Get.snackbar(
        'Login Failed',
        'An unexpected error occurred',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // Register
  Future<void> register({required UUser user}) async {
    try {
      MyDeviceUtils.hideKeyboard(Get.context!);
      isLoading.value = true;

      final response = await auth.createUserWithEmailAndPassword(
        email: user.userEmail,
        password: user.userPassword,
      );

      if (response.user != null) {
        final userCollection = firestore.collection('users');
        await userCollection.doc(response.user!.uid).set(user.toJson());

        Get.snackbar(
          'Account Created',
          'Please verify your email',
          snackPosition: SnackPosition.BOTTOM,
        );

        isLoading.value = false;
        await sendEmailVerification();
        Get.offAll(() => const VerifyEmailScreen());
      } else {
        isLoading.value = false;
        Get.snackbar(
          'Registration Failed',
          'Please try again',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } on FirebaseAuthException catch (e) {
      isLoading.value = false;
      Get.snackbar(
        'Register Failed',
        MyHelperFunctions.getAuthErrorMessage(e),
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      isLoading.value = false;
      Get.snackbar(
        'Register Failed',
        'An unexpected error occurred',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // Send email verification
  Future<void> sendEmailVerification() async {
    try {
      isResendingEmail.value = true;
      await auth.currentUser?.sendEmailVerification();
      isResendingEmail.value = false;

      Get.snackbar(
        'Email Sent',
        'Verification email has been sent',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      isResendingEmail.value = false;
      Get.snackbar(
        'Email Verification Failed',
        'Please try again',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // Send password reset email
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      isResettingPassword.value = true;
      MyDeviceUtils.hideKeyboard(Get.context!);

      await auth.sendPasswordResetEmail(email: email);

      isResettingPassword.value = false;
      return;
    } on FirebaseAuthException catch (e) {
      isResettingPassword.value = false;
      Get.snackbar(
        'Password Reset Failed',
        MyHelperFunctions.getAuthErrorMessage(e),
        snackPosition: SnackPosition.BOTTOM,
      );
      rethrow;
    } catch (e) {
      isResettingPassword.value = false;
      Get.snackbar(
        'Password Reset Failed',
        'An unexpected error occurred',
        snackPosition: SnackPosition.BOTTOM,
      );
      rethrow;
    }
  }

  // Logout
  Future<void> logout() async {
    try {
      stopEmailVerificationCheck();
      await auth.signOut();
      Get.offAll(() => const LoginScreen());
    } catch (e) {
      Get.snackbar(
        'Logout Failed',
        'Please try again',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // Get current user email
  String getCurrentUserEmail() {
    return auth.currentUser?.email ?? '';
  }

  // Clear controllers
  void clearControllers() {
    firstNameController.clear();
    lastNameController.clear();
    userEmailController.clear();
    userPasswordController.clear();
    userConfirmPasswordController.clear();
    resetEmailController.clear();
  }
}
