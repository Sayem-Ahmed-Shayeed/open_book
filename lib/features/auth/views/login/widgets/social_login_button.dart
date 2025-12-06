// lib/features/auth/views/login/widgets/social_login_buttons.dart
import 'package:flutter/material.dart';
import 'package:open_book/utils/constants/image_strings.dart';
import 'package:open_book/utils/constants/sizes.dart';

class SocialLoginButtons extends StatelessWidget {
  const SocialLoginButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(100),
          ),
          child: IconButton(
            onPressed: () {
              // Google sign in
            },
            icon: Image.asset(MyImages.tGoogleLogo, width: 24, height: 24),
          ),
        ),
        const SizedBox(width: MySizes.spaceBtwItems),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(100),
          ),
          child: IconButton(
            onPressed: () {
              // Facebook sign in
            },
            icon: Image.asset(MyImages.tFacebookLogo, width: 24, height: 24),
          ),
        ),
      ],
    );
  }
}
