
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:s_store/common/widgets/icons/circular_icon.dart';
import 'package:s_store/utils/constants/colors.dart';
import 'package:s_store/utils/constants/sizes.dart';
import 'package:s_store/utils/helpers/helper_functions.dart';

class TBottomAddToCartWidget extends StatelessWidget {
  const TBottomAddToCartWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFunctions.isDarkMode(context);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: TSizes.defaultSpace,vertical: TSizes.defaultSpace/2),
      decoration: BoxDecoration(
        color: isDark?TColors.darkGrey:TColors.light,
        borderRadius: const BorderRadius.only(topLeft:Radius.circular( TSizes.cardRadiusLg),topRight:Radius.circular( TSizes.cardRadiusLg))
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            spacing: TSizes.spaceBtwItems,
            children: [
              TCircularIcon(
              icon:Iconsax.minus,
              backgroundColor: TColors.darkerGrey,
              width: 40,height: 40,
              color: TColors.white,),
              
              Text('2',style: Theme.of(context).textTheme.titleSmall,),

              TCircularIcon(
              icon:Iconsax.add,
              backgroundColor:  TColors.black,
              width: 40,height: 40,
              color: TColors.white,),
              
            ],
          ),
           ElevatedButton(
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.all(TSizes.md),
              backgroundColor: TColors.black,
              side: const BorderSide(color: TColors.black)
            ),
            onPressed:(){}, child:const Text("Add to Cart"))
          ,
        ],
      ),
    );

  }
}