
import 'package:flutter/material.dart';
import 'package:s_store/utils/constants/images_strings.dart';
import 'package:s_store/utils/constants/sizes.dart';
import 'package:s_store/utils/constants/text_strings.dart';

class THeader extends StatelessWidget {
  const THeader({
    super.key,
    required this.isDark,
  });

  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
     
      children: [
    Image(
      height: TSizes.productItemHeight,
      image:AssetImage(isDark?TImages.lightLogo:TImages.darkLogo)),
    Text(TTexts.tLoginTitle,style: Theme.of(context).textTheme.headlineMedium,),
    
    SizedBox(height:TSizes.sm,),
    
    Text(TTexts.tLoginSubTitle,style: Theme.of(context).textTheme.bodyMedium,),
    // form 
      ],
    );
  }
}