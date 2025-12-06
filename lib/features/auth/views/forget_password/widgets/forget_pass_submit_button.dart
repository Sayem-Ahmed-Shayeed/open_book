import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../utils/constants/text_strings.dart';
import '../../../controller/auth_controller.dart';
import '../screens/password_reset_email_sent_screen.dart';

class ForgetPasswordSubmitButton extends StatelessWidget {
  const ForgetPasswordSubmitButton({
    super.key,
    required this.formKey,
    required this.authController,
  });

  final GlobalKey<FormState> formKey;
  final AuthController authController;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () async {
            if (formKey.currentState!.validate()) {
              try {
                await authController.sendPasswordResetEmail(
                  authController.resetEmailController.text,
                );
                Get.to(
                  () => PasswordResetEmailSentScreen(
                    email: authController.resetEmailController.text,
                  ),
                );
              } catch (e) {
                // Error handled in controller
              }
            }
          },
          child: authController.isResettingPassword.value
              ? const CupertinoActivityIndicator(color: Colors.white)
              : const Text(MyTexts.submit),
        ),
      ),
    );
  }
}
