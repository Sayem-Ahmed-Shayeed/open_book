import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/text_strings.dart';
import '../../../controller/auth_controller.dart';
import '../../../models/user.dart';

class CreateNewAccount extends StatelessWidget {
  const CreateNewAccount({
    super.key,
    required this.inDarkMode,
    required this.authController,
    required this.formKey,
  });

  final bool inDarkMode;
  final AuthController authController;
  final GlobalKey<FormState> formKey;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => SizedBox(
        width: Get.width,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: inDarkMode ? MyColors.black : MyColors.black,
            foregroundColor: Colors.white,
          ),
          onPressed: () {
            if (formKey.currentState!.validate()) {
              if (authController.checkBoxStatus.value) {
                authController.register(
                  user: UUser(
                    userName:
                        '${authController.firstNameController.text} ${authController.lastNameController.text}',
                    userEmail: authController.userEmailController.text,
                    userPassword: authController.userPasswordController.text,
                    createdAt: DateTime.now(),
                  ),
                );
              } else {
                Get.snackbar(
                  snackPosition: SnackPosition.BOTTOM,
                  "Please accept the terms and conditions",
                  "You must accept the terms and conditions to create an account",
                );
              }
            }
          },
          child: authController.isLoading.value
              ? CupertinoActivityIndicator(color: Colors.white)
              : Text(MyTexts.createAccount),
        ),
      ),
    );
  }
}
