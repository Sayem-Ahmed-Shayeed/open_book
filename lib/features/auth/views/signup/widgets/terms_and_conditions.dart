import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../controller/auth_controller.dart';

class TermsAndConditions extends StatelessWidget {
  const TermsAndConditions({
    super.key,
    required this.authController,
    required this.theme,
  });

  final AuthController authController;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Obx(
          () => Checkbox(
            activeColor: MyColors.secondary,
            checkColor: MyColors.white,
            value: authController.checkBoxStatus.value,
            onChanged: (value) {
              authController.checkBoxStatus.value = value!;
            },
          ),
        ),
        Expanded(
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(text: 'I agree to ', style: theme.textTheme.bodySmall),
                TextSpan(
                  text: 'Privacy Policy',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.blue,
                    decoration: TextDecoration.underline,
                  ),
                ),
                TextSpan(text: ' and ', style: theme.textTheme.bodySmall),
                TextSpan(
                  text: 'Terms of Use',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.blue,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
