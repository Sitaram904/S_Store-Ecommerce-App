

import 'package:flutter/material.dart';
import 'package:s_store/common/widgets/brands/brand_card.dart';
import 'package:s_store/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:s_store/utils/constants/colors.dart';
import 'package:s_store/utils/constants/sizes.dart';
import 'package:s_store/utils/helpers/helper_functions.dart';

class TBrandShowCase extends StatelessWidget {
  const TBrandShowCase({
    super.key, required this.pImages,
  
  });
  final List<String> pImages;


  @override
  Widget build(BuildContext context) {
    final isDark = THelperFunctions.isDarkMode(context);

    return TRoundedContainer(
     
      showBorder: true,
      borderColor: TColors.grey,
      backgroundColor: Colors.transparent,
      margin: const EdgeInsets.only(bottom: TSizes.spaceBtwItems),
      padding: const EdgeInsets.all(TSizes.md),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: TSizes.xs,
         mainAxisSize: MainAxisSize.min,

        children: [
          //brand with product count 
           TBrandCard(showBorder: false,),
           //top 3 products
           
           Row(
            spacing:TSizes.sm,
             children:pImages.map((image)=>
             
               brandTopPImageWidget(isDark,image),
             ).toList()
           
                       )
        ],
      ),
    );
  }

  Expanded brandTopPImageWidget(bool isDark,String image) {
    return Expanded(
                 child: TRoundedContainer(
                  height: 100,
                  padding: const EdgeInsets.all(TSizes.md),
                  backgroundColor: isDark?TColors.darkGrey:TColors.light,
                  child: Image(fit: BoxFit.contain, image:AssetImage(image) ),
                 ),
               );
  }
}
