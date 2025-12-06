// lib/features/auth/views/login/widgets/login_header.dart
import 'package:flutter/material.dart';
import 'package:open_book/utils/constants/text_strings.dart';
import 'package:open_book/utils/helpers/helper_functions.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = MyHelperFunctions.isDarkMode(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(MyTexts.LoginTitle, style: theme.textTheme.headlineMedium),
        const SizedBox(height: 8),
        Text(MyTexts.LoginSubTitle, style: theme.textTheme.bodyMedium),
      ],
    );
  }
}
