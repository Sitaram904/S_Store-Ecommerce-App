import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:s_store/features/auth/controllers/onboarding_controller.dart';
import 'package:s_store/features/auth/screens/onboarding/widgets/arrow_button.dart';
import 'package:s_store/features/auth/screens/onboarding/widgets/dot_navigation.dart';
import 'package:s_store/features/auth/screens/onboarding/widgets/onboarding_page.dart';
import 'package:s_store/features/auth/screens/onboarding/widgets/onboarding_skip.dart';
import 'package:s_store/utils/constants/images_strings.dart';
import 'package:s_store/utils/constants/text_strings.dart';


class Onboarding extends StatelessWidget {
  const Onboarding({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnboardingController());

    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: controller.pageController,
            onPageChanged:controller.updatePageIndicator,
            children:const [
              OnboardingPage(image: TImages.tOnBoardingImage1,
               title: TTexts.tOnBoardingTitle1, 
               subtitle: TTexts.tOnBoardingSubTitle1
               ),

              OnboardingPage(image: TImages.tOnBoardingImage2,
               title: TTexts.tOnBoardingTitle2, 
               subtitle: TTexts.tOnBoardingSubTitle2
               ),

              OnboardingPage(image: TImages.tOnBoardingImage3,
               title: TTexts.tOnBoardingTitle3, 
               subtitle: TTexts.tOnBoardingSubTitle3
               ),
            ],
          ),
        //  skip button 
        OnBoardingSkip(),
        // Dot navigatoin smoothpageIndicator 
        OnBoardingdotNavigation(),
        // arrow button 
        ArrowButton()
        ],
      ),
    );
  }
}
