
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:iconsax/iconsax.dart';
import 'package:s_store/utils/constants/colors.dart';

class TRattingBarIndicator extends StatelessWidget {
  const TRattingBarIndicator({
    super.key, required this.ratting,
  });
final double ratting;
  @override
  Widget build(BuildContext context) {
    return RatingBarIndicator(
     itemCount: 5,
     itemSize: 20,
     unratedColor: TColors.grey,
     rating: ratting,
     itemBuilder:(_,index)=>Icon(Iconsax.star1,color: TColors.primary,)
    
    );
  }
}
