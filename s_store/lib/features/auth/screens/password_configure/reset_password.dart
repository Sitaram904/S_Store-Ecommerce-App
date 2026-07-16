import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/utils.dart';
import 'package:s_store/features/auth/screens/login/login_screen.dart';
import 'package:s_store/utils/constants/images_strings.dart';
import 'package:s_store/utils/constants/sizes.dart';
import 'package:s_store/utils/constants/text_strings.dart';
import 'package:s_store/utils/helpers/helper_functions.dart';

class ResetPassword extends StatelessWidget {
  const ResetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () {
              Get.back();
            },
            icon: const Icon(CupertinoIcons.clear),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(TSizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
        Image(
                width: THelperFunctions.screenWidth()*0.6
                ,
                image:AssetImage(TImages.deliveredEmailIllustration)),
                const SizedBox(height:TSizes.spaceBtwSections,),
                //title and subtitle
                Text(TTexts.tPasswordResetEmail,style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
                ),
                const SizedBox(height:TSizes.spaceBtwItems,),

                const SizedBox(height:TSizes.spaceBtwItems,),

                Text("${TTexts.tResetPasswordSubtitle.capitalize}",style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
                ),
                const SizedBox(height:TSizes.spaceBtwSections,),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(onPressed:(){}, child:const Text(TTexts.done)),
                ),
                  const SizedBox(height:TSizes.spaceBtwItems,),
                SizedBox(
                  width: double.infinity,
                  child: TextButton(onPressed:(){Get.offAll(()=>LoginScreen());}, child:const Text(TTexts.resendEmail)),
                )
          ],
        ),
      ),
    );
  }
}
