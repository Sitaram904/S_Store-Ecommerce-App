import 'package:flutter/material.dart';
import 'package:s_store/common/styles/spacing_style.dart.dart';
import 'package:s_store/utils/constants/sizes.dart';
import 'package:s_store/utils/constants/text_strings.dart';
import 'package:s_store/utils/helpers/helper_functions.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key, required this.imageSuccess, required this.successTitle, required this.successSubTitle, this.onPressed});
  final String imageSuccess;
  final String successTitle;
  final String successSubTitle;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {

    return  Scaffold(
      body:SingleChildScrollView(
        child: Padding(padding:TSpacingStyle.paddingWithAppBarHeight*2,
        child:Column(
          children: [
Image(
                width: THelperFunctions.screenWidth()*0.6
                ,
                image:AssetImage(imageSuccess)),
                const SizedBox(height:TSizes.spaceBtwSections,),
                //title and subtitle
                Text(successTitle,style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
                ),
                const SizedBox(height:TSizes.spaceBtwItems,),

                const SizedBox(height:TSizes.spaceBtwItems,),

                Text(successSubTitle,style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
                ),
                const SizedBox(height:TSizes.spaceBtwSections,),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(onPressed:onPressed, child:const Text(TTexts.tContinue)),
                ),
          ],
        ),),
      ),
    );
  }
}