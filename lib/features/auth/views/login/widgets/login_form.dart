import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';
import '../../../controller/auth_controller.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.put(AuthController());
    return Form(
      child: Column(
        children: [
          TextFormField(
            controller: authController.userEmailController,
            decoration: InputDecoration(
              labelText: MyTexts.email,
              prefixIcon: Icon(Iconsax.direct_right),
            ),
          ),
          SizedBox(height: MySizes.spaceBtwInputFields),
          Obx(
            () => TextFormField(
              controller: authController.userPasswordController,
              obscureText: authController.passwordVisible.value,
              decoration: InputDecoration(
                labelText: MyTexts.password,
                prefixIcon: Icon(Iconsax.password_check),
                suffixIcon: GestureDetector(
                  onTap: () {
                    authController.passwordVisible.value =
                        !authController.passwordVisible.value;
                  },
                  child: Icon(
                    authController.passwordVisible.value
                        ? Iconsax.eye
                        : Iconsax.eye_slash,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
