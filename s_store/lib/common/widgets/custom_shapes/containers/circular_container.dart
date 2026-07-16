import 'package:flutter/material.dart';
import 'package:s_store/utils/constants/colors.dart';

class TCircularContainer extends StatelessWidget {
  const TCircularContainer({
    super.key,
    this.height=400,
    this.width=400,
    this.borderRadius,
    this.paddingVal,
    this.child,
    this.backgroundColor, 
  });

  final double? height;
  final double? width;
  final double? borderRadius;
  final double? paddingVal;
  final Widget? child;
  final Color? backgroundColor;
 

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Durations.long4,
      height: height,
      width:width,
      padding: EdgeInsets.all(paddingVal??0),
      decoration: BoxDecoration(
        color: backgroundColor?? TColors.white.withAlpha(23),
        borderRadius: BorderRadius.circular(borderRadius??400),
      ),
    );
  }
}
