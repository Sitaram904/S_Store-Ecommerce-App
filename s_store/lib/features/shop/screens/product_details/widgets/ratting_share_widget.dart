
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:s_store/utils/constants/sizes.dart';

class TRattingShare extends StatelessWidget {
  const TRattingShare({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(Iconsax.star,color: Colors.amber,size: 24),
            SizedBox(width:TSizes.spaceBtwItems/2,),
            Text.rich(
              TextSpan(children: [
                TextSpan(text:'5.0',style:Theme.of(context).textTheme.bodyLarge),
                const TextSpan(text:'(199)'),
              ])
            ),
            // share icon 
          ],
        ),
            Icon(Icons.share,size: TSizes.iconMd,)
    
      ],
    );
  }
}
