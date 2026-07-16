
import 'package:flutter/material.dart';
import 'package:s_store/common/widgets/appbar/appbar.dart';
import 'package:s_store/common/widgets/products/cart/cart_menue_icon.dart';
import 'package:s_store/utils/constants/colors.dart';
import 'package:s_store/utils/constants/text_strings.dart';

class THomeAppBar extends StatelessWidget {
  const THomeAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TAppbar(
      showBackArrow: false,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(TTexts.homeAppbarTitle,style:Theme.of(context).textTheme.labelMedium!.copyWith(
            color: TColors.grey
          ),),
          Text(TTexts.homeAppbarSubTitle,style:Theme.of(context).textTheme.headlineSmall!.copyWith(
    
            color: TColors.white
          ),),
        ],
        
      ),
      actions: [
        TCartCounterIcon(iconColor:TColors.white,)
      ],
    );
  }
}