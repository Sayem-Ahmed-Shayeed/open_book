import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';
import '../../../controller/auth_controller.dart';

class SignUpForm extends StatelessWidget {
  const SignUpForm({super.key, required this.authController});

  final AuthController authController;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // First & Last Name
        Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: authController.firstNameController,
                decoration: const InputDecoration(
                  labelText: MyTexts.firstName,
                  prefixIcon: Icon(Iconsax.user),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'First name is required';
                  }
                  return null;
                },
              ),
            ),
            const SizedBox(width: MySizes.spaceBtwInputFields),
            Expanded(
              child: TextFormField(
                controller: authController.lastNameController,
                decoration: const InputDecoration(
                  labelText: MyTexts.lastName,
                  prefixIcon: Icon(Iconsax.user),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Last name is required';
                  }
                  return null;
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: MySizes.spaceBtwInputFields),

        // Email
        TextFormField(
          controller: authController.userEmailController,
          decoration: const InputDecoration(
            labelText: MyTexts.email,
            prefixIcon: Icon(Iconsax.direct_right),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Email is required';
            }
            if (!GetUtils.isEmail(value)) {
              return 'Please enter a valid email';
            }
            return null;
          },
        ),
        const SizedBox(height: MySizes.spaceBtwInputFields),

        // Password
        Obx(
          () => TextFormField(
            controller: authController.userPasswordController,
            obscureText: authController.passwordVisible.value,
            decoration: InputDecoration(
              labelText: MyTexts.password,
              prefixIcon: const Icon(Iconsax.password_check),
              suffixIcon: GestureDetector(
                onTap: () {
                  authController.passwordVisible.value =
                      !authController.passwordVisible.value;
                },
                child: Icon(
                  authController.passwordVisible.value
                      ? Iconsax.eye
                      : Iconsax.eye_slash,
                ),
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Password is required';
              }
              if (value.length < 6) {
                return 'Password must be at least 6 characters';
              }
              return null;
            },
          ),
        ),
        const SizedBox(height: MySizes.spaceBtwInputFields),

        // Confirm Password
        Obx(
          () => TextFormField(
            controller: authController.userConfirmPasswordController,
            obscureText: authController.passwordVisible.value,
            decoration: InputDecoration(
              labelText: 'Confirm Password',
              prefixIcon: const Icon(Iconsax.password_check),
              suffixIcon: GestureDetector(
                onTap: () {
                  authController.passwordVisible.value =
                      !authController.passwordVisible.value;
                },
                child: Icon(
                  authController.passwordVisible.value
                      ? Iconsax.eye
                      : Iconsax.eye_slash,
                ),
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please confirm your password';
              }
              if (value != authController.userPasswordController.text) {
                return 'Passwords do not match';
              }
              return null;
            },
          ),
        ),
      ],
    );
  }
}
