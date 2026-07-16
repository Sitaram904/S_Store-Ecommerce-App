
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:iconsax/iconsax.dart';
import 'package:s_store/features/auth/controllers/signup_controller.dart';
import 'package:s_store/utils/constants/colors.dart';
import 'package:s_store/utils/constants/sizes.dart';
import 'package:s_store/utils/validators/validation.dart';

import '../../../../../utils/constants/text_strings.dart';

class TSignUpForm extends StatelessWidget {
  const TSignUpForm({
    super.key,
    required this.isDark,
  });

  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SignupController());

    return Form(
      key: controller.signupFormKey,
      child:Column(
      spacing: TSizes.spaceBtwInputFields,
      children: [
        SizedBox(),
        Row(
          spacing:  TSizes.spaceBtwInputFields,
          children: [
            Expanded(child: TextFormField(
              controller: controller.firstName,
              validator:(value)=>TValidation.validateEmptyText(TTexts.tFirstName, value),
              expands: false,
              decoration: const InputDecoration(
                labelText:TTexts.tFirstName,
                prefixIcon:Icon(Iconsax.user),
              ),
            
            )),
         
            Expanded(child: TextFormField(
              controller: controller.lastName,

              expands: false,
              validator:(value)=>TValidation.validateEmptyText(TTexts.tLastName, value),

               decoration: const InputDecoration(
                labelText:TTexts.tLastName,
                prefixIcon:Icon(Iconsax.user),
              ),
              ))
          ],
        ),
        //username
         TextFormField(
              controller: controller.userName,
              validator:(value)=>TValidation.validateEmptyText(TTexts.tUserName, value),

              expands: false,
              decoration: const InputDecoration(
                labelText:TTexts.tUserName,
                prefixIcon: Icon(Iconsax.user_edit),
              ),
            
            ),
    
        //email
         TextFormField(
              controller: controller.email,

              expands: false,
              validator:(value)=>TValidation.validatEmail(TTexts.tFirstName),

              decoration: const InputDecoration(
                labelText:TTexts.tEmail,
                prefixIcon: Icon(Iconsax.direct),
              ),
            
            ),
    
        //Phone Number
         TextFormField(
              controller: controller.phoneNumber,
              validator:(value)=>TValidation.validatePhoneNumber(TTexts.tPhoneNumber),
    
              decoration: const InputDecoration(
                labelText:TTexts.tPhoneNumber,
                prefixIcon: Icon(Iconsax.call),
              ),
            
            ),
    
        //password
         TextFormField(
              controller: controller.password,

          obscureText: true,
              validator:(value)=>TValidation.validatPassword(TTexts.tFirstName),

              decoration: const InputDecoration(
                labelText:TTexts.password,
                prefixIcon: Icon(Iconsax.password_check),
                suffixIcon: Icon(Iconsax.eye_slash),
              ),
            
            ),
    
        
        SizedBox(),
            //term and condition checkbox 
              FittedBox(
              child: Row(
                spacing: TSizes.spaceBtwItems,
                children: [
                  SizedBox(height: 24,width: 24, child: Checkbox(value:true, onChanged:(val){})),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(text:TTexts.tAgreeTo,style:Theme.of(context).textTheme.bodySmall),
                        TextSpan(text:' ${TTexts.tPrivacyPolicy} ',style:Theme.of(context).textTheme.bodyMedium!.apply(
                          color:isDark?TColors.white:TColors.primary,
                          decoration: TextDecoration.underline,
                          decorationColor:isDark?TColors.white:TColors.primary,
              
                        )),
              
                        TextSpan(text:TTexts.tAnd,style:Theme.of(context).textTheme.bodySmall),
              
                        TextSpan(text:' ${TTexts.tTrermsOfUse} ',style:Theme.of(context).textTheme.bodyMedium!.apply(
                          color:isDark?TColors.white:TColors.primary,
                          decoration: TextDecoration.underline,
                          decorationColor:isDark?TColors.white:TColors.primary,
              
                        )),
                      ]
                    )
                  ),
              
                ],
              ),
            ),


             //sighup button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed:()=>controller.signup(),
                  child: Text(TTexts.tcreateAccount),
                ),
              ),
    
    
    
    
    
      ],
    ));
  }
}