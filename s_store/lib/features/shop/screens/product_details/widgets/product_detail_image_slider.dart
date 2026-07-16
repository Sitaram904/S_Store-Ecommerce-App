
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:s_store/common/widgets/appbar/appbar.dart';
import 'package:s_store/common/widgets/custom_shapes/containers/trounded_image.dart';
import 'package:s_store/common/widgets/custom_shapes/curved_edges/curved_edge_widget.dart';
import 'package:s_store/common/widgets/icons/circular_icon.dart';
import 'package:s_store/utils/constants/colors.dart';
import 'package:s_store/utils/constants/images_strings.dart';
import 'package:s_store/utils/constants/sizes.dart';
import 'package:s_store/utils/helpers/helper_functions.dart';

class TProductDetailImageSlider extends StatelessWidget {
  const TProductDetailImageSlider({
    super.key,
    
  });



  @override
  Widget build(BuildContext context) {
    final isDark = THelperFunctions.isDarkMode(context);

    return TCurveEdgeWidget(
      child: Container(
        color: isDark ? TColors.darkerGrey : TColors.light,
        child: Stack(
          children: [
            // main larg icon
            SizedBox(
              height: 400,
              width: double.infinity,
              child: Padding(
                padding: const EdgeInsets.all(
                  TSizes.productImageRadius * 2,
                ),
                child: Image(image: AssetImage(TImages.productImage5)),
              ),
            ),
    
            // slider image
            Positioned(
              right: 0,
              bottom: 30,
              left: TSizes.defaultSpace,
              child: SizedBox(
                height: 80,
                child: ListView.separated(
                  physics: AlwaysScrollableScrollPhysics(),
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemCount: 9,
                
                  itemBuilder: (context, index) {
                    return TRoundedImage(
                      width: 80,
                      padding: const EdgeInsets.all(TSizes.sm),
                      border: Border.all(color: TColors.primary),
                      fit: BoxFit.contain,
                      backgroundColor: isDark
                          ? TColors.dark
                          : TColors.white,
                      imageUrl: TImages.productImage65,
                    );
                  },
                  separatorBuilder: (_,_){
                    return const SizedBox( width: TSizes.spaceBtwItems);
                  },
                  
                ),
              ),
            ),
    
            // app bar 
            const TAppbar(
              showBackArrow: true,
              
              actions: [
                TCircularIcon(icon:Iconsax.heart5,color:Colors.red,),
    
              ],
            )
          ],
        ),
      ),
    );
  }
}
