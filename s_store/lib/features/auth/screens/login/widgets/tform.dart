
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:s_store/bottom_navigation_bar.dart';
import 'package:s_store/features/auth/screens/password_configure/forget_password.dart';
import 'package:s_store/features/auth/screens/sign_up/sign_up_screen.dart';
import 'package:s_store/utils/constants/sizes.dart';
import 'package:s_store/utils/constants/text_strings.dart';

class TForm extends StatelessWidget {
  const TForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Form(child:Column(
    
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        TextFormField(
          decoration: const InputDecoration(prefixIcon:Icon(Iconsax.direct_right),labelText:TTexts.email),
    
        ),
        const SizedBox(height: TSizes.spaceBtwInputFields,),
      
        TextFormField(
          decoration: const InputDecoration(
            prefixIcon:Icon(Iconsax.password_check),labelText:TTexts.password,
            suffixIcon: Icon(Iconsax.eye_slash)
            ),
    
        ),
        const SizedBox(height: TSizes.spaceBtwInputFields/2,),
        // remember me 
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Checkbox(value: true, onChanged:(value){},),
            const Text(TTexts.tRememberMe),
            Spacer(),
            //forget password button
            TextButton(onPressed:(){
              Get.to(()=>const ForgetPassword());
            }, child:const Text(TTexts.tForgetPassword))
          ],
        ),
        const SizedBox(height: TSizes.spaceBtwInputFields*2,),
      
      // sign in button 
      SizedBox(
        width: double.infinity,
        child: ElevatedButton(onPressed:(){
          Get.offAll(()=>TBottomNavigationBar());
        }, child:Text(TTexts.tsignin))),
    
        const SizedBox(height: TSizes.spaceBtwItems,),
    
        // create account btn 
           
      SizedBox(
        width: double.infinity,
        child: OutlinedButton(
          style: OutlinedButton.styleFrom(
            side: BorderSide(color:Colors.grey)
          ),
          onPressed:(){Get.to(()=>const SignUpScreen());}, child:Text(TTexts.tcreateAccount))),
    
        const SizedBox(height: TSizes.spaceBtwSections,),
    
    
      ],
    
    )
    );
  }
}
