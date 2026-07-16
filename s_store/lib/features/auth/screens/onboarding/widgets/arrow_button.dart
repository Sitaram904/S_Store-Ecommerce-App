
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:s_store/features/auth/controllers/onboarding_controller.dart';
import 'package:s_store/utils/constants/colors.dart';
import 'package:s_store/utils/constants/sizes.dart';
import 'package:s_store/utils/device/device_utility.dart';
import 'package:s_store/utils/helpers/helper_functions.dart';

class ArrowButton extends StatelessWidget {
  const ArrowButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
   final  isDark = THelperFunctions.isDarkMode(context);
   final controller = OnboardingController.instance;
    return Positioned(
      bottom:TDeviceUtils.getBottomNavigationBarHeight(),
      right: TSizes.defaultSpace,
    child:ElevatedButton(
      style: ElevatedButton.styleFrom(
        shape:const CircleBorder(),
        backgroundColor:isDark?TColors.primary:TColors.dark
      ),
      onPressed:(){
controller.nextPage();
      }, 
    child:const Icon(Iconsax.arrow_right_3)));
  }
}
