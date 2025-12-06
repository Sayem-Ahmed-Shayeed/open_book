// lib/app.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:open_book/features/auth/controller/auth_controller.dart';
import 'package:open_book/utils/theme/theme.dart';

import 'features/auth/views/signup/screens/auth_gate.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(AuthController());

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: MyAppTheme.lightTheme,
      darkTheme: MyAppTheme.darkTheme,
      home: const AuthGate(),
    );
  }
}
