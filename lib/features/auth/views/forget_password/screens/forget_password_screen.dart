// lib/features/auth/views/signup/views/forget_password_screen.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:open_book/features/auth/controller/auth_controller.dart';

import '../../../../../common/widgets/default_padding.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../login/screens/login_screen.dart';
import '../widgets/forget_pass_email_field.dart';
import '../widgets/forget_pass_submit_button.dart';
import '../widgets/forget_password_header.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final authController = Get.find<AuthController>();
    final formKey = GlobalKey<FormState>();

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
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: MySizes.spaceBtwSections),
                ForgetPasswordHeader(theme: theme),

                const SizedBox(height: MySizes.spaceBtwSections),

                ForgetPasswordEmailField(authController: authController),

                const SizedBox(height: MySizes.spaceBtwSections),

                ForgetPasswordSubmitButton(
                  formKey: formKey,
                  authController: authController,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
