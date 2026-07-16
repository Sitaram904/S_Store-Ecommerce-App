
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:iconsax/iconsax.dart';
import 'package:s_store/common/styles/shadows.dart';
import 'package:s_store/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:s_store/common/widgets/custom_shapes/containers/trounded_image.dart';
import 'package:s_store/common/widgets/icons/circular_icon.dart';
import 'package:s_store/common/widgets/texts/t_brand_title_text_with_verified_icon.dart';
import 'package:s_store/features/shop/screens/product_details/product_details_screen.dart';
import 'package:s_store/utils/constants/colors.dart';
import 'package:s_store/utils/constants/images_strings.dart';
import 'package:s_store/utils/constants/sizes.dart';
import 'package:s_store/utils/helpers/helper_functions.dart';

class TProductCartVertical extends StatelessWidget {
  const TProductCartVertical({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFunctions.isDarkMode(context);
    return GestureDetector(
      
      onTap: (){Get.to(ProductDetailsScreen());},
      child: Container(
        width: 180,
        padding:const EdgeInsets.all(2),
        decoration: BoxDecoration(
          boxShadow:[
      
          TShadowStyle.horizontalProductShadow
          ],
          borderRadius: BorderRadius.circular(TSizes.productImageRadius),
          color: isDark?TColors.darkerGrey:TColors.white
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Thumnail ,wishlist btn, discount tag 
            // details 
            TRoundedContainer(
              height: 180,
              padding:  EdgeInsets.zero,
              backgroundColor: isDark?TColors.dark:TColors.light,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // thumbnail image 
                  TRoundedImage(
                     backgroundColor: isDark?TColors.dark:TColors.light,
                    imageUrl: TImages.productImage1,padding:EdgeInsets.all(TSizes.xs),),
                //  sale tag 
                Positioned(
                  top: TSizes.md,
                  left:TSizes.sm,
                  child: TRoundedContainer(
                    
                    radius: TSizes.sm,
                    backgroundColor: TColors.secondary.withAlpha(204),
                    padding: const EdgeInsets.symmetric(horizontal:TSizes.sm,vertical: TSizes.xs),
                    child:Text('25%',style: Theme.of(context).textTheme.labelLarge!.copyWith(color: TColors.black),),
                  ),
                ),
                  // favorite icon 
      
            Positioned(
                right:2,
                top: 2,
              child: TCircularIcon(icon:Iconsax.heart5,color: Colors.red,onPressed: (){},),
            )
                ],
              ),
            ),
             const   SizedBox(height: TSizes.spaceBtwItems/2,),
       
            //detail
            Padding(padding:EdgeInsets.only(left:TSizes.sm),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ProductTitleText(),
                TBrandTitleWithVerifiedIcon(title:'Nike'),
            
      
      
      
           
              ],
            ),
            ),
            Spacer(),

             Padding(
               padding: const EdgeInsets.only(left:TSizes.sm),
               child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                      Text('\$35.5',overflow: TextOverflow.ellipsis,maxLines: 1,style: Theme.of(context).textTheme.headlineMedium,),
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
               ),
             )
      
      
          
      
          ],
        ),
        
      ),
    );
  }
}

class ProductTitleText extends StatelessWidget {
  const ProductTitleText({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      maxLines: 2,
      textAlign: TextAlign.left,
      'Green Nike Air Shoes Branded Rj24 ',
      style: Theme.of(context).textTheme.labelLarge!.copyWith(fontWeight: FontWeight.w500)
    );
  }
}
