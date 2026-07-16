
import 'package:flutter/material.dart';
import 'package:s_store/common/widgets/custom_shapes/containers/trounded_image.dart';
import 'package:s_store/common/widgets/texts/t_brand_title_text_with_verified_icon.dart';
import 'package:s_store/common/widgets/texts/t_product_title_text.dart';
import 'package:s_store/utils/constants/colors.dart';
import 'package:s_store/utils/constants/images_strings.dart';
import 'package:s_store/utils/constants/sizes.dart';
import 'package:s_store/utils/helpers/helper_functions.dart';

class TCartItem extends StatelessWidget {
  const TCartItem({
    super.key,
  });


  @override
  Widget build(BuildContext context) {
     final isDark = THelperFunctions.isDarkMode(context);

    return Row(
      spacing: TSizes.spaceBtwItems,
      children: [

        //image 
         TRoundedImage(imageUrl: TImages.productImage1,height: 60,width: 60,
         padding: EdgeInsets.all(TSizes.sm),
         backgroundColor:isDark?TColors.darkerGrey:TColors.light,
         ),
          
        //  price,title and size 
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
          const    TBrandTitleWithVerifiedIcon(title:'Nike'),
           Flexible(child: const   TProductTitleText(title:'Black Sports Shoes',maxLines: 1,)),
              // Attributes
              Text.rich(TextSpan(children: [
                TextSpan(
                  text: 'Color ',style:Theme.of(context).textTheme.bodySmall,
                ),
                TextSpan(
                  text: 'Green',style:Theme.of(context).textTheme.bodyLarge,
                ),
                TextSpan(
                  text: 'Size ',style:Theme.of(context).textTheme.bodySmall,
                ),
                TextSpan(
                  text: 'UK 80',style:Theme.of(context).textTheme.bodyLarge,
                ),
              ]))
            ],
          ),
        )
      ],
    );
  }
}