import 'package:flutter/material.dart';
import 'package:s_store/common/widgets/appbar/appbar.dart';
import 'package:s_store/common/widgets/custom_shapes/containers/trounded_image.dart';
import 'package:s_store/common/widgets/products/product_cart/product_cart_horizontal.dart';
import 'package:s_store/common/widgets/texts/section_heading.dart';
import 'package:s_store/utils/constants/images_strings.dart';
import 'package:s_store/utils/constants/sizes.dart';

class SubCategoryScreen extends StatelessWidget {
  const SubCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TAppbar(title: Text('Sports'),showBackArrow: true,),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            children: [
              // banner 
              TRoundedImage(
                width: double.infinity,
                applyImageRadius: true,
                padding: EdgeInsets.zero,
                imageUrl: TImages.promoBanner1),
                const SizedBox(height: TSizes.spaceBtwSections,),

                // sub - category 
                Column(
                  children: [
                    // heading 
                    TSectionHeading(title:'Sport shirts',onPressed: (){},),
                const SizedBox(height: TSizes.spaceBtwItems/2,),

                SizedBox(
                  height: 120,
                  child: ListView.separated(
                    padding: EdgeInsets.symmetric(horizontal:TSizes.xs),
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    separatorBuilder: (_,_)=>const SizedBox(width: TSizes.spaceBtwItems,),
                    itemCount: 4,
                    itemBuilder: (_,index) {
                      return const TProductCartHorizontal();
                    }
                  ),
                ),


                  ],
                ),
                const SizedBox(height:TSizes.spaceBtwSections,),
                Column(
                  children: [
                    // heading 
                    TSectionHeading(title:'Sport shooes',onPressed: (){},),
                const SizedBox(height: TSizes.spaceBtwItems/2,),

                SizedBox(
                  height: 120,
                  child: ListView.separated(
                    padding: EdgeInsets.symmetric(horizontal:TSizes.xs),
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    separatorBuilder: (_,_)=>const SizedBox(width: TSizes.spaceBtwItems,),
                    itemCount: 4,
                    itemBuilder: (_,index) {
                      return const TProductCartHorizontal();
                    }
                  ),
                ),


                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}