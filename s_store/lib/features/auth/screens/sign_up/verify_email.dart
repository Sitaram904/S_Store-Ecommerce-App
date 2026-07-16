import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:s_store/common/widgets/success/success_screen.dart';
import 'package:s_store/features/auth/screens/login/login_screen.dart';
import 'package:s_store/utils/constants/images_strings.dart';
import 'package:s_store/utils/constants/sizes.dart';
import 'package:s_store/utils/constants/text_strings.dart';
import 'package:s_store/utils/helpers/helper_functions.dart';


class VerifyEmailScreen extends StatelessWidget {
  const VerifyEmailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
automaticallyImplyLeading: false,
actions: [
IconButton(onPressed:(){
Get.offAll(()=>LoginScreen());
}, icon:const Icon(CupertinoIcons.clear))
],

      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
       
            children: [
              Image(
                width: THelperFunctions.screenWidth()*0.6
                ,
                image:AssetImage(TImages.deliveredEmailIllustration)),
                const SizedBox(height:TSizes.spaceBtwSections,),
                //title and subtitle
                Text(TTexts.confirmEmail,style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
                ),
                const SizedBox(height:TSizes.spaceBtwItems,),

                Text(TTexts.tFromEmail,style: Theme.of(context).textTheme.labelLarge,
                textAlign: TextAlign.center,
                ),

                const SizedBox(height:TSizes.spaceBtwItems,),

                Text(TTexts.confirmEmailSubTitle,style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
                ),
                const SizedBox(height:TSizes.spaceBtwSections,),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(onPressed:(){
               Get.to(()=>SuccessScreen(
                imageSuccess: TImages.successfulPaymentIcon,
                
                 successTitle: TTexts.yourAccountCreatedTitle,
                  successSubTitle: TTexts.yourAccountCreatedSubTitle,
                  onPressed:()=>Get.offAll(()=>LoginScreen()))
                  
                  );

                  }, child:const Text(TTexts.tContinue)),
                ),
            
                const SizedBox(height:TSizes.spaceBtwItems,),
                SizedBox(
                  width: double.infinity,
                  child: TextButton(onPressed:(){Get.back();}, child:const Text(TTexts.resendEmail)),
                )
            ],
            
          ),
        ),
      )
    );
  }
}