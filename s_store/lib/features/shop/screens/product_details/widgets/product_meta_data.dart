import 'package:flutter/material.dart';
import 'package:s_store/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:s_store/common/widgets/images/tcircular_image.dart';
import 'package:s_store/common/widgets/texts/t_brand_title_text_with_verified_icon.dart';
import 'package:s_store/common/widgets/texts/t_product_price_text.dart';
import 'package:s_store/common/widgets/texts/t_product_title_text.dart';
import 'package:s_store/utils/constants/colors.dart';
import 'package:s_store/utils/constants/enums.dart';
import 'package:s_store/utils/constants/images_strings.dart';
import 'package:s_store/utils/constants/sizes.dart';
import 'package:s_store/utils/helpers/helper_functions.dart';

class ProductMetaData extends StatelessWidget {
  const ProductMetaData({super.key});

  @override
  Widget build(BuildContext context) {
    final _ = THelperFunctions.isDarkMode(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // price and  sale price 
        Row(
          
          children: [
            // sale tag 
               TRoundedContainer(
                 
                 radius: TSizes.sm,
                 backgroundColor: TColors.secondary.withAlpha(204),
                 padding: const EdgeInsets.symmetric(horizontal:TSizes.sm,vertical: TSizes.xs),
                 child:Text('25%',style: Theme.of(context).textTheme.labelLarge!.copyWith(color: TColors.black),),
               ),
              const  SizedBox(width: TSizes.spaceBtwItems,),

            // price
            Text('\$250',style:Theme.of(context).textTheme.titleSmall!.apply(decoration:TextDecoration.lineThrough)),
              TProductPriceText(price:'175',currencySign: '\$',isLarge: true,),
              const  SizedBox(width: TSizes.spaceBtwItems/1.5,),
             

          ],
        ),
              const  SizedBox(height: TSizes.spaceBtwItems/3,),

        
              // title 
                  const TProductTitleText(title:'Green Nike Sports Shirt'),
                  const  SizedBox(height: TSizes.spaceBtwItems/1.5,),


         Row(
                spacing: TSizes.spaceBtwItems,
                children: [
                  const TProductTitleText(title:'status'),

                  Text('In Stock',style:Theme.of(context).textTheme.titleMedium,),
                ],
              ),

                  const  SizedBox(height: TSizes.spaceBtwItems/1.5,),


              // brands 
              Row(
                children: [
                  TCircularImage(image:TImages.cosmeticsIcon,
                  width: 32,
                  height: 32,
               
                  ),
                  const TBrandTitleWithVerifiedIcon(title:'Nike',brandTextSize:TextSizes.medium,),
                ],
              )
      ],
    );
  }
}