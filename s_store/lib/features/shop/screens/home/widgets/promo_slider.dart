import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:s_store/common/widgets/custom_shapes/containers/circular_container.dart';
import 'package:s_store/common/widgets/custom_shapes/containers/trounded_image.dart';
import 'package:s_store/features/shop/controllers/home_controller.dart';
import 'package:s_store/utils/constants/colors.dart';
import 'package:s_store/utils/constants/images_strings.dart';
import 'package:s_store/utils/constants/sizes.dart';

class TPromoCarouselSlider extends StatelessWidget {
  const TPromoCarouselSlider({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(THomeController());
    return Column(
      children: [
    Padding(
      padding: const EdgeInsets.symmetric(horizontal:TSizes.sm),
      child: CarouselSlider(
        
        items: [
              TRoundedImage(imageUrl:TImages.promoBanner1,padding: EdgeInsets.zero,),
              TRoundedImage(imageUrl:TImages.promoBanner2,padding: EdgeInsets.zero,),
              TRoundedImage(imageUrl:TImages.promoBanner3,padding: EdgeInsets.zero,),
            ], options: CarouselOptions(
              viewportFraction: 1,
              onPageChanged:(index,_)=>controller.carouselCounter.value=index,
              autoPlay: true
            )),
    ),
           SizedBox(height:TSizes.spaceBtwItems,),
           //carousal dotes 
          Obx(
            ()=> Row(
              spacing:TSizes.sm,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for(int i=0;i<3;i++)  TCircularContainer(width: 20, height: 4, backgroundColor:controller.carouselCounter.value==i?TColors.buttonPrimary:TColors.grey),
              ],
            ),
          )  
    
      ],
    
    
    );
  }
}
