import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/text_strings.dart';
import '../../../../../utils/helpers/helper_functions.dart';
import '../../../controller/auth_controller.dart';
import '../../../models/user.dart';

class LoginButton extends StatelessWidget {
  const LoginButton({super.key, required this.authController});

  final AuthController authController;

  @override
  Widget build(BuildContext context) {
    final inDarkMode = MyHelperFunctions.isDarkMode(context);
    return Obx(
      () => SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: inDarkMode ? MyColors.white : MyColors.black,
            foregroundColor: inDarkMode ? MyColors.black : MyColors.white,
          ),
          onPressed: () {
            authController.login(
              user: UUser(
                userName: '',
                userEmail: authController.userEmailController.text,
                userPassword: authController.userPasswordController.text,
                createdAt: DateTime.now(),
              ),
            );
          },
          child: authController.isLoading.value
              ? CupertinoActivityIndicator(color: Colors.white)
              : Text(MyTexts.login),
        ),
      ),
    );
  }
}
