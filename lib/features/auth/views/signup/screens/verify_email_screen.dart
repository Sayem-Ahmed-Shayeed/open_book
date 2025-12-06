// lib/features/auth/views/signup/views/verify_email_screen.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:open_book/features/auth/controller/auth_controller.dart';
import 'package:open_book/utils/constants/image_strings.dart';
import 'package:open_book/utils/constants/sizes.dart';

import '../../../../../common/widgets/default_padding.dart';
import '../../login/screens/login_screen.dart';

class VerifyEmailScreen extends StatefulWidget {
  const VerifyEmailScreen({super.key});

  @override
  State<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  late AuthController authController;

  @override
  void initState() {
    super.initState();
    authController = Get.find<AuthController>();
    // Start listening for email verification
    authController.startEmailVerificationCheck();
  }

  @override
  void dispose() {
    authController.stopEmailVerificationCheck();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: defaultPadding,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    onPressed: () {
                      authController.stopEmailVerificationCheck();
                      authController.logout();
                    },
                    icon: const Icon(CupertinoIcons.clear),
                  ),
                ],
              ),
              // Image
              Image.asset(
                MyImages.deliveredEmailIllustration,
                width: Get.width * 0.6,
              ),
              const SizedBox(height: MySizes.spaceBtwSections),

              // Title
              Text(
                'Verify Your Email',
                style: theme.textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: MySizes.spaceBtwItems),

              // Email
              Text(
                authController.getCurrentUserEmail(),
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: MySizes.spaceBtwItems),

              // Subtitle
              Text(
                'We have sent a verification link to your email. Please check your inbox and click the link to verify your account.',
                style: theme.textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: MySizes.spaceBtwSections),

              // Verifying indicator
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CupertinoActivityIndicator(),
                  const SizedBox(width: MySizes.spaceBtwItems),
                  Text(
                    'Waiting for verification...',
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
              const SizedBox(height: MySizes.spaceBtwSections),

              // Resend button
              SizedBox(
                width: double.infinity,
                child: Obx(
                  () => OutlinedButton(
                    onPressed: authController.isResendingEmail.value
                        ? null
                        : () => authController.sendEmailVerification(),
                    child: authController.isResendingEmail.value
                        ? const CupertinoActivityIndicator()
                        : const Text('Resend Email'),
                  ),
                ),
              ),
              const SizedBox(height: MySizes.spaceBtwItems),

              // Back to login
              TextButton(
                onPressed: () {
                  authController.stopEmailVerificationCheck();
                  authController.logout();
                  Get.offAll(() => const LoginScreen());
                },
                child: const Text('Back to Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
