// lib/features/auth/views/login/views/login_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:open_book/features/auth/controller/auth_controller.dart';
import 'package:open_book/utils/constants/sizes.dart';
import 'package:open_book/utils/helpers/helper_functions.dart';

import '../../../../../common/widgets/default_padding.dart';
import '../../forget_password/screens/forget_password_screen.dart';
import '../widgets/create_account_button.dart';
import '../widgets/login_button.dart';
import '../widgets/login_form.dart';
import '../widgets/login_header.dart';
import '../widgets/my_divider.dart';
import '../widgets/remember_me.dart';
import '../widgets/social_login_button.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.put(AuthController());
    final theme = Theme.of(context);
    final inDarkMode = MyHelperFunctions.isDarkMode(context);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: defaultPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: MySizes.spaceBtwSections),

                // Header
                LoginHeader(),

                const SizedBox(height: MySizes.spaceBtwSections),

                // Form
                const LoginForm(),

                const SizedBox(height: MySizes.spaceBtwItems),

                // Remember Me & Forget Password
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    RememberMe(authController: authController),

                    TextButton(
                      onPressed: () =>
                          Get.to(() => const ForgetPasswordScreen()),
                      child: const Text('Forget Password?'),
                    ),
                  ],
                ),
                const SizedBox(height: MySizes.spaceBtwSections),

                // Login Button
                LoginButton(authController: authController),

                const SizedBox(height: MySizes.spaceBtwItems),

                // Create Account Button
                CreateAccountButton(inDarkMode: inDarkMode),

                const SizedBox(height: MySizes.spaceBtwSections),

                // Divider
                MyDivider(theme: theme),

                const SizedBox(height: MySizes.spaceBtwItems),

                // Social Login
                SocialLoginButtons(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
