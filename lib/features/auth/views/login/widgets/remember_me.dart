import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../controller/auth_controller.dart';

class RememberMe extends StatelessWidget {
  const RememberMe({super.key, required this.authController});

  final AuthController authController;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Row(
        children: [
          Checkbox(
            activeColor: MyColors.secondary,
            checkColor: MyColors.white,
            value: authController.rememberMe.value,
            onChanged: (value) {
              authController.rememberMe.value = value!;
            },
          ),
          const Text('Remember Me'),
        ],
      ),
    );
  }
}
