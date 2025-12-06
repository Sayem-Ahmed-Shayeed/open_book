// lib/features/auth/views/signup/views/password_reset_email_sent_screen.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:open_book/features/auth/controller/auth_controller.dart';
import 'package:open_book/utils/constants/image_strings.dart';
import 'package:open_book/utils/constants/sizes.dart';

import '../../../../../common/widgets/default_padding.dart';
import '../../login/screens/login_screen.dart';

class PasswordResetEmailSentScreen extends StatelessWidget {
  final String email;

  const PasswordResetEmailSentScreen({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final authController = Get.find<AuthController>();

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () => Get.offAll(() => const LoginScreen()),
            icon: const Icon(CupertinoIcons.clear),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: defaultPadding,
          child: Column(
            children: [
              // Image
              Image.asset(
                MyImages.deliveredEmailIllustration,
                width: Get.width * 0.6,
              ),
              const SizedBox(height: MySizes.spaceBtwSections),

              // Title
              Text(
                'Password Reset Email Sent',
                style: theme.textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: MySizes.spaceBtwItems),

              // Email
              Text(
                email,
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: MySizes.spaceBtwItems),

              // Subtitle
              Text(
                'We have sent a password reset link to your email. Please check your inbox and follow the instructions to reset your password.',
                style: theme.textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: MySizes.spaceBtwSections),

              // Done Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    authController.resetEmailController.clear();
                    Get.offAll(() => const LoginScreen());
                  },
                  child: const Text('Done'),
                ),
              ),
              const SizedBox(height: MySizes.spaceBtwItems),

              // Resend Email
              Obx(
                () => TextButton(
                  onPressed: authController.isResettingPassword.value
                      ? null
                      : () async {
                          try {
                            await authController.sendPasswordResetEmail(email);
                            Get.snackbar(
                              'Email Sent',
                              'Password reset email has been resent',
                              snackPosition: SnackPosition.BOTTOM,
                            );
                          } catch (e) {
                            // Error handled in controller
                          }
                        },
                  child: authController.isResettingPassword.value
                      ? const CupertinoActivityIndicator()
                      : const Text('Resend Email'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
