

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:s_store/features/shop/screens/cart/cart_screen.dart';
import 'package:s_store/utils/constants/colors.dart';

class TCartCounterIcon extends StatelessWidget {
  const TCartCounterIcon({
    super.key,  this.iconColor,
  });
final Color? iconColor;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      width: 50,
      child: Stack(
        children:[ 
          IconButton(onPressed:(){
          Get.to(()=>CartScreen());
        }, icon: Icon(Iconsax.shopping_bag,color: iconColor??TColors.white
        ,)),
        Positioned(
          right: 0,
          child: Badge(
            padding: EdgeInsets.zero,
            smallSize:18,largeSize:18, backgroundColor:TColors.black,
          label: Center(child: Text('3',style:Theme.of(context).textTheme.labelLarge!.copyWith(color: TColors.white,fontVariations:[FontVariation.opticalSize(0.8)]),)),
          )
          
          )
        ]
      ),
    );
  }
}
