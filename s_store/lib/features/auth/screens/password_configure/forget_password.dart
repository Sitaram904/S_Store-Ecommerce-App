import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/instance_manager.dart';
import 'package:iconsax/iconsax.dart';
import 'package:s_store/features/auth/screens/password_configure/reset_password.dart';
import 'package:s_store/utils/constants/sizes.dart';
import 'package:s_store/utils/constants/text_strings.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding( padding:const EdgeInsets.all(TSizes.defaultSpace),
      child:Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //headings
          Text(TTexts.tForgetPasswordTitle,style:Theme.of(context).textTheme.headlineMedium,),
          SizedBox(height:TSizes.spaceBtwItems,),
          Text(TTexts.tForgetPasswordSubTitle,style:Theme.of(context).textTheme.labelMedium,),
          SizedBox(height:TSizes.spaceBtwSections*2,),


          TextFormField(
           decoration: InputDecoration(
            labelText: TTexts.tEmail,
            prefixIcon: const Icon(Iconsax.direct_right)
           ),
          ),

          SizedBox(height:TSizes.spaceBtwSections,),


          // submit button 

          SizedBox(width: double.infinity,
          child:ElevatedButton(onPressed:(){
            Get.to(()=>ResetPassword());
          },
           child: const Text(TTexts.submit) ),
          )
        ],
      ),
      ),
    );
  }
}