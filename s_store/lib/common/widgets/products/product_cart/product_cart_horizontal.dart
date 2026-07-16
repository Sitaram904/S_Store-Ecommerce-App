import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:s_store/common/styles/shadows.dart';
import 'package:s_store/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:s_store/common/widgets/custom_shapes/containers/trounded_image.dart';
import 'package:s_store/common/widgets/icons/circular_icon.dart';
import 'package:s_store/common/widgets/texts/t_brand_title_text_with_verified_icon.dart';
import 'package:s_store/common/widgets/texts/t_product_price_text.dart';
import 'package:s_store/common/widgets/texts/t_product_title_text.dart';
import 'package:s_store/utils/constants/colors.dart';
import 'package:s_store/utils/constants/images_strings.dart';
import 'package:s_store/utils/constants/sizes.dart';
import 'package:s_store/utils/helpers/helper_functions.dart';

class TProductCartHorizontal extends StatelessWidget {
  const TProductCartHorizontal({super.key});

  @override
  Widget build(BuildContext context) {
         final isDark = THelperFunctions.isDarkMode(context);

    return Container(
      width: 320,
      padding: const EdgeInsets.all(1),
      decoration: BoxDecoration(
        boxShadow:[
TShadowStyle.horizontalProductShadow

    
        ],
        borderRadius: BorderRadius.circular(TSizes.productImageRadius),
        color:isDark?TColors.darkerGrey:TColors.softGrey,
      ),
      child: Row(
        children: [
          // thumbnail 
          TRoundedContainer(
            height: 120,
           
            
            padding: const EdgeInsets.all(TSizes.sm),
            backgroundColor: isDark?TColors.dark:TColors.light,
            child: Stack(
              children: [
                // thumbnail image 
                SizedBox(
                  height: 120,
                  width: 120,
                  
                  child: TRoundedImage(
                    backgroundColor: Colors.transparent,
                    padding: EdgeInsets.zero,
                  fit: BoxFit.cover,
                    imageUrl:TImages.productImage1,applyImageRadius: true,)),

                // sale tag 

                Positioned(
                  top: 12,
             child: TRoundedContainer(
          radius: TSizes.sm,
          backgroundColor: TColors.secondary.withAlpha(204),
          padding: const EdgeInsets.symmetric(horizontal:TSizes.sm,vertical: TSizes.xs),
          child: Text('25%',style: Theme.of(context).textTheme.labelLarge!.apply(
            color: TColors.black
          ),),
             ),
                ),

                Positioned(
                  top: 0,
                  right: 0,
                  child: TCircularIcon(icon: Iconsax.heart5,color:Colors.red,),
                )

              ],
            ),
          )
       
      //  details 
      ,SizedBox(
        width: 172,
        child: Padding(
          padding: const EdgeInsets.only(top:TSizes.sm,left: TSizes.sm),
          child: Column(
            children: [
               Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TProductTitleText(title:'Green Nike Half Sleeves Shirt',smallSize: true,),
                  const SizedBox(height: TSizes.spaceBtwItems/2,),
                  TBrandTitleWithVerifiedIcon(title:'Nike'),
                       
                ],
               ),
               Spacer(),
               Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                const   Flexible(child: TProductPriceText(price:'257.0')),
                  // add to cart 
                   Container(
                        decoration: const BoxDecoration(
                          color: TColors.dark,
                          borderRadius:BorderRadius.only(
                            topLeft: Radius.circular(TSizes.cardRadiusMd),
                            bottomRight: Radius.circular(TSizes.productImageRadius)
                          )
                          
                        ),
                        child: SizedBox(
                           height: TSizes.iconLg*1.2,
                           width: TSizes.iconLg*1.2,
                          child: 
                        Icon(Iconsax.add,color: TColors.white,),),
                      )
                ],
               )
          
            ],
          ),
        ),
      )
        ],
      ),
    );
  }
}