
import 'package:flutter/material.dart';
import 'package:s_store/utils/constants/colors.dart';
import 'package:s_store/utils/constants/sizes.dart';
import 'package:s_store/utils/helpers/helper_functions.dart';

class TVerticalImageText extends StatelessWidget {
  const TVerticalImageText({super.key, required this.text, required this.image,  this.textColor=TColors.white, this.backgroundColor, this.onTap,  this.radious=26});
  final String text;
  final String image;
  final Color textColor;
  final Color? backgroundColor;
  final VoidCallback? onTap;
  final double radious ;
  @override
  Widget build(BuildContext context) {
    final isDark = THelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(right: TSizes.spaceBtwItems),
        child: Column(
          children: [
            CircleAvatar(
              backgroundColor: backgroundColor??(isDark?TColors.black:TColors.white),
              radius: radious,
              child: Padding(
                padding: const EdgeInsets.all(TSizes.md / 2),
                child: ClipRRect(
                  clipBehavior: Clip.antiAlias,
                  borderRadius: BorderRadius.circular(100),
                  child: Image(fit: BoxFit.cover, image: AssetImage(image),color:isDark?TColors.light:TColors.dark,),
                ),
              ),
            ),
            const SizedBox(height: TSizes.spaceBtwItems / 2),
            SizedBox(
              width: 56,
              child: Text(
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
                text,
                style: Theme.of(
                  context,
                ).textTheme.labelMedium!.copyWith(color:textColor),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
