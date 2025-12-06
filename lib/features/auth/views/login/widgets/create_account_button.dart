import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/text_strings.dart';
import '../../signup/screens/sign_up_screen.dart';

class CreateAccountButton extends StatelessWidget {
  const CreateAccountButton({super.key, required this.inDarkMode});

  final bool inDarkMode;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          backgroundColor: inDarkMode ? MyColors.black : MyColors.white,
          foregroundColor: inDarkMode ? MyColors.white : MyColors.black,
        ),
        onPressed: () => Get.to(() => SignupScreen()),
        child: const Text(MyTexts.createAccount),
      ),
    );
  }
}
