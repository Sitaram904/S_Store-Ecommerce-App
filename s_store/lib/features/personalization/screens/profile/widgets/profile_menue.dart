import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:s_store/utils/constants/sizes.dart';

class TProfileMenue extends StatelessWidget {
  const TProfileMenue({
    super.key,
    required this.title,
    required this.value,
     this.iconData=Iconsax.arrow_right_34,
    this.onTap,
  });

  final String title, value;
  final IconData iconData;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
    onTap:onTap,
      child: Padding( 
        padding: const EdgeInsets.symmetric(vertical: TSizes.spaceBtwItems/1.5),
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: Text(
                title,
                style: Theme.of(context).textTheme.bodySmall,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Expanded(
              flex: 5,
              child: Text(value, style: Theme.of(context).textTheme.bodyMedium),
            ),
             Expanded(child: Icon(iconData , size: 18)),
          ],
        ),
      ),
    );
  }
}
