import 'package:flutter/material.dart';
import 'package:s_store/common/widgets/brands/brand_show_case.dart';
import 'package:s_store/common/widgets/layouts/grid_layout.dart';
import 'package:s_store/common/widgets/products/product_cart/product_cart_vertical.dart';
import 'package:s_store/common/widgets/texts/section_heading.dart';
import 'package:s_store/utils/constants/images_strings.dart';
import 'package:s_store/utils/constants/sizes.dart';

class TcategoryTab extends StatelessWidget {
  const TcategoryTab({super.key});

  @override
  Widget build(BuildContext context) {
    return  Padding(padding:const EdgeInsets.symmetric(horizontal:  TSizes.defaultSpace),
            //brands
            child:Align(
              alignment: Alignment.topCenter,
              child: ListView(
                padding: EdgeInsets.symmetric(vertical:TSizes.defaultSpace),
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                children: [
                  TBrandShowCase(pImages: [
                    
                    TImages.productImage1,
                    TImages.productImage23,
                    TImages.productImage21,
                    ],),
                  TBrandShowCase(pImages: [
                    
                    TImages.productImage20,
                    TImages.productImage5,
                    TImages.productImage64,
                    ],),

                    // products 
                    TSectionHeading(onPressed: (){}, title: 'You might like',showActionButton: true,),
                    const SizedBox(height: TSizes.spaceBtwItems,),

                    TGridLayout(itemCount:4,
                     itemBuilder:(_,index){
                      return TProductCartVertical();
                     })
                ],
              ),
            ),
            );
  }
}