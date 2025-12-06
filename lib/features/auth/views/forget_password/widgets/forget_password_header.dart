import 'package:flutter/material.dart';

import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';

class ForgetPasswordHeader extends StatelessWidget {
  const ForgetPasswordHeader({super.key, required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          MyTexts.tForgetPasswordTitle,
          style: theme.textTheme.headlineMedium,
        ),
        const SizedBox(height: MySizes.spaceBtwItems),
        Text(
          MyTexts.tForgetPasswordSubTitle,
          style: theme.textTheme.bodyMedium,
        ),
      ],
    );
  }
}
