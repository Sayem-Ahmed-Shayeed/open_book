import 'package:flutter/material.dart';
import 'package:get/get_utils/src/get_utils/get_utils.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../utils/constants/text_strings.dart';
import '../../../controller/auth_controller.dart';

class ForgetPasswordEmailField extends StatelessWidget {
  const ForgetPasswordEmailField({super.key, required this.authController});

  final AuthController authController;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: authController.resetEmailController,
      decoration: const InputDecoration(
        labelText: MyTexts.email,
        prefixIcon: Icon(Iconsax.direct_right),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Email is required';
        }
        if (!GetUtils.isEmail(value)) {
          return 'Please enter a valid email';
        }
        return null;
      },
    );
  }
}
