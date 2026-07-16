

import 'package:flutter/material.dart';
import 'package:s_store/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:s_store/common/widgets/images/tcircular_image.dart';
import 'package:s_store/common/widgets/texts/t_brand_title_text_with_verified_icon.dart';
import 'package:s_store/utils/constants/enums.dart';
import 'package:s_store/utils/constants/images_strings.dart';
import 'package:s_store/utils/constants/sizes.dart';

class TBrandCard extends StatelessWidget {
  const TBrandCard({
    super.key,  this.showBorder=true, this.onTap,
  });
  final bool showBorder;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:onTap,
      child: TRoundedContainer(
        padding: EdgeInsets.all(TSizes.sm),
        showBorder: showBorder,
        backgroundColor: Colors.transparent,
        child: Row(
      
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // icon
            Flexible(child: TCircularImage(image:TImages.clothIcon,backgroundColor: Colors.transparent,)),
            const SizedBox(width: TSizes.spaceBtwItems/2,)
      
            // Text 
            ,Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                        const TBrandTitleWithVerifiedIcon(title:'Nike',brandTextSize: TextSizes.large,),
                        Text('256 products'
                        ,overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.labelMedium,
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
