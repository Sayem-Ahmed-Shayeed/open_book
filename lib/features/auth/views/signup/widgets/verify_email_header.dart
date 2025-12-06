import 'package:flutter/material.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';
import '../../../controller/auth_controller.dart';

class VerifyEmailHeader extends StatelessWidget {
  const VerifyEmailHeader({
    super.key,
    required this.theme,
    required this.authController,
    required this.inDarkMode,
  });

  final ThemeData theme;
  final AuthController authController;
  final bool inDarkMode;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          MyTexts.EmailVerificationTitle,
          style: theme.textTheme.headlineMedium,
        ),

        SizedBox(height: MySizes.spaceBtwItems),
        Text(authController.getCurrentUserEmail()),
        SizedBox(height: MySizes.spaceBtwItems),
        Text(
          MyTexts.EmailVerificationSubTitle,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: inDarkMode ? MyColors.darkGrey : Colors.grey,
          ),
        ),
      ],
    );
  }
}
