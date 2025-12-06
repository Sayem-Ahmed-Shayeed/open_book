import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../../../utils/constants/sizes.dart';
import '../../login/screens/login_screen.dart';
import 'on_boarding_content.dart';

class OnBoardingFooter extends StatelessWidget {
  const OnBoardingFooter({
    super.key,
    required this.controller,
    required this.pages,
    required this.currentPage,
    required this.onComplete,
  });

  final PageController controller;
  final List<OnBoardingContent> pages;
  final RxInt currentPage;
  final VoidCallback? onComplete;

  @override
  Widget build(BuildContext context) {
    print("Build");
    return Positioned(
      bottom: MySizes.spaceBtwSections,
      left: 0,
      right: 0,
      child: Column(
        children: [
          SmoothPageIndicator(
            controller: controller,
            count: pages.length,
            effect: const WormEffect(
              dotHeight: 8,
              dotWidth: 8,
              activeDotColor: Colors.black,
            ),
          ),
          const SizedBox(height: MySizes.spaceBtwSections),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Obx(
              () => SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (currentPage.value == pages.length - 1) {
                      if (onComplete != null) {
                        onComplete!();
                      } else {
                        Get.offAll(() => const LoginScreen());
                      }
                    } else {
                      controller.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    }
                  },
                  child: Text(
                    currentPage.value == pages.length - 1
                        ? 'Get Started'
                        : 'Next',
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
