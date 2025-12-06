import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';
import '../../login/screens/login_screen.dart';

class SkipButton extends StatelessWidget {
  const SkipButton({super.key, required this.onComplete});

  final VoidCallback? onComplete;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: MySizes.defaultSpace,
      right: MySizes.defaultSpace,

      child: TextButton(
        onPressed: () {
          if (onComplete != null) {
            onComplete!();
          } else {
            Get.offAll(() => const LoginScreen());
          }
        },
        child: const Text(MyTexts.skip),
      ),
    );
  }
}
