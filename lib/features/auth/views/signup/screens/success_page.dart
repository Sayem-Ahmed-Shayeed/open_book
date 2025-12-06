// lib/features/auth/views/signup/views/email_verified_success_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:open_book/features/home/views/home_screen.dart';
import 'package:open_book/utils/constants/image_strings.dart';
import 'package:open_book/utils/constants/sizes.dart';

import '../../../../../common/widgets/default_padding.dart';

class EmailVerifiedSuccessScreen extends StatelessWidget {
  const EmailVerifiedSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: defaultPadding,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: MySizes.spaceBtwSections * 2),

                // Success Animation
                Lottie.asset(
                  MyImages.successfullyRegisterAnimation,
                  width: Get.width * 0.6,
                  repeat: false,
                ),
                const SizedBox(height: MySizes.spaceBtwSections),

                // Title
                Text(
                  'Email Verified!',
                  style: theme.textTheme.headlineMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: MySizes.spaceBtwItems),

                // Subtitle
                Text(
                  'Congratulations! Your email has been successfully verified. You can now access all features of the app.',
                  style: theme.textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: MySizes.spaceBtwSections * 2),

                // Continue Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Get.offAll(() => const HomeScreen()),
                    child: const Text('Continue to Home'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
