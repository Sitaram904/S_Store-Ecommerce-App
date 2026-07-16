import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:s_store/common/widgets/icons/circular_icon.dart';
import 'package:s_store/utils/constants/colors.dart';
import 'package:s_store/utils/constants/sizes.dart';

class ProductQuantityAddRemove extends StatelessWidget {
  const ProductQuantityAddRemove({
    super.key,
    required this.isDark,
  });

  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Add Remove Buttons 
        TCircularIcon(
          icon:Iconsax.minus,
          width: 32,
          height: 32,
          size: TSizes.md,
          color:isDark?TColors.white:TColors.black,
          backgroundColor:isDark?TColors.darkerGrey:TColors.light,
        ),
        const SizedBox(width: TSizes.spaceBtwItems,),
        Text('2',style: Theme.of(context).textTheme.titleSmall,),
        const SizedBox(width: TSizes.spaceBtwItems,),
        TCircularIcon(
          icon:Iconsax.add,
          width: 32,
          height: 32,
          size: TSizes.md,
          color:TColors.white,
          backgroundColor:TColors.primary,
        ),
      ],
    );
  }
}
