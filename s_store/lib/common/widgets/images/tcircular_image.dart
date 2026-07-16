
import 'package:flutter/material.dart';
import 'package:s_store/utils/constants/colors.dart';
import 'package:s_store/utils/constants/sizes.dart';
import 'package:s_store/utils/helpers/helper_functions.dart';

class TCircularImage extends StatelessWidget {
  const TCircularImage({
    super.key,
    this.height = 56,
    this.width = 56,
    this.padding = TSizes.sm,
    this.overlayColor,
    this.backgroundColor,
    required this.image,
    this.boxFit = BoxFit.cover,
    this.isNetworkImage = false,
  });

  final double height, width, padding;
  final Color? overlayColor;
  final Color? backgroundColor;
  final String image;
  final BoxFit? boxFit;
  final bool isNetworkImage;

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFunctions.isDarkMode(context);

    return Container(
      height: height,
      width: width,
      clipBehavior: Clip.antiAlias,
      padding:  EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: isDark ? TColors.black : TColors.white,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Image(
        fit: boxFit,
        
        image: isNetworkImage?NetworkImage(image): AssetImage(image),
        color:   overlayColor ==null ? (isDark? TColors.white : TColors.black):null,
      ),
    );
  }
}
