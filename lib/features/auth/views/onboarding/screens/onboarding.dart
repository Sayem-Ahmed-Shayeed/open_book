// lib/features/auth/views/onboarding/views/onboarding.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:open_book/utils/constants/image_strings.dart';
import 'package:open_book/utils/constants/text_strings.dart';

import '../widgets/on_boarding_content.dart';
import '../widgets/on_boarding_footer.dart';
import '../widgets/skip_button.dart';

class Onboarding extends StatelessWidget {
  final VoidCallback? onComplete;

  const Onboarding({super.key, this.onComplete});

  @override
  Widget build(BuildContext context) {
    final controller = PageController();
    final currentPage = 0.obs;

    final pages = [
      OnBoardingContent(
        image: MyImages.tOnBoardingImage1,
        title: MyTexts.tOnBoardingSubTitle1,
        subtitle: MyTexts.tOnBoardingSubTitle1,
      ),
      OnBoardingContent(
        image: MyImages.tOnBoardingImage2,
        title: MyTexts.tOnBoardingTitle2,
        subtitle: MyTexts.tOnBoardingSubTitle2,
      ),
      OnBoardingContent(
        image: MyImages.tOnBoardingImage3,
        title: MyTexts.tOnBoardingTitle3,
        subtitle: MyTexts.tOnBoardingSubTitle3,
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            PageView(
              controller: controller,
              onPageChanged: (index) => currentPage.value = index,
              children: pages,
            ),
            SkipButton(onComplete: onComplete),
            OnBoardingFooter(
              controller: controller,
              pages: pages,
              currentPage: currentPage,
              onComplete: onComplete,
            ),
          ],
        ),
      ),
    );
  }
}
