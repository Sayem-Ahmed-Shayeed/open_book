// lib/features/auth/views/signup/views/signup_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:open_book/features/auth/controller/auth_controller.dart';
import 'package:open_book/utils/constants/sizes.dart';
import 'package:open_book/utils/constants/text_strings.dart';
import 'package:open_book/utils/helpers/helper_functions.dart';

import '../../../../../common/widgets/default_padding.dart';
import '../widgets/create_new_account_button.dart';
import '../widgets/signup_form.dart';
import '../widgets/terms_and_conditions.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();
    final theme = Theme.of(context);
    final formKey = GlobalKey<FormState>();
    final inDarkMode = MyHelperFunctions.isDarkMode(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Create Account')),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: defaultPadding,
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    MyTexts.createAccount,
                    style: theme.textTheme.headlineMedium,
                  ),
                  const SizedBox(height: MySizes.spaceBtwSections),
                  SignUpForm(authController: authController),
                  const SizedBox(height: MySizes.spaceBtwItems),

                  // Terms & Conditions
                  TermsAndConditions(
                    authController: authController,
                    theme: theme,
                  ),
                  const SizedBox(height: MySizes.spaceBtwSections),

                  // Create Account Button
                  CreateNewAccount(
                    formKey: formKey,
                    authController: authController,
                    inDarkMode: inDarkMode,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
