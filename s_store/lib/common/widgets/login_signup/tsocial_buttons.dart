
import 'package:flutter/material.dart';
import 'package:s_store/utils/constants/colors.dart';
import 'package:s_store/utils/constants/images_strings.dart';
import 'package:s_store/utils/constants/sizes.dart';

class IconFooter extends StatelessWidget {
  const IconFooter({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: TSizes.spaceBtwItems,
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: TColors.darkGrey,
                 width: 1.5
            ),
            shape: BoxShape.circle
          
          ),
          child: IconButton(
            
            onPressed: (){},
            icon: Image(
              width: TSizes.iconMd,
              height: TSizes.iconMd,
              image:AssetImage(TImages.tGoogleLogo)),
            ),
        ),
        Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: TColors.darkGrey,
              width: 1.5
    
            ),
            shape: BoxShape.circle
          
          ),
          child: IconButton(
            
            onPressed: (){},
            icon: Image(
              width: TSizes.iconMd,
              height: TSizes.iconMd,
              image:AssetImage(TImages.tFacebookLogo)),
            ),
        )
      ],
    );
  }
}
