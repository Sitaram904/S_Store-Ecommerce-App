import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:s_store/common/widgets/custom_shapes/containers/primary_header_container.dart';
import 'package:s_store/common/widgets/custom_shapes/containers/search_container.dart';
import 'package:s_store/common/widgets/products/product_cart/product_cart_vertical.dart';
import 'package:s_store/common/widgets/texts/section_heading.dart';
import 'package:s_store/features/shop/screens/all_products/all_products.dart';
import 'package:s_store/features/shop/screens/home/widgets/home_app_bar.dart';
import 'package:s_store/features/shop/screens/home/widgets/home_categories_list.dart';
import 'package:s_store/features/shop/screens/home/widgets/promo_slider.dart';
import 'package:s_store/utils/constants/colors.dart';
import 'package:s_store/utils/constants/sizes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
   
    return SingleChildScrollView(
      child: Column(
        children: [
          TPrimaryHeaderContainer(
            child: Column(
              children: [
                THomeAppBar(),

                const SizedBox(height: TSizes.spaceBtwSections),
                // searchbar
                TSearchContainer(text: 'Search in store...'),
                const SizedBox(height: TSizes.spaceBtwSections),

                //scrollable catogeries
                Padding(
                  padding: const EdgeInsets.only(
                    left: TSizes.defaultSpace,
                    right: TSizes.defaultSpace,
                  ),
                  child: Column(
                    children: [
                      TSectionHeading(
                        textColor: TColors.white,
                        title: 'Popular Categories',
                        showActionButton: false,
                      ),
                      const SizedBox(height: TSizes.spaceBtwItems),

                      THomeCategories(),
                    ],
                  ),
                ),
                const SizedBox(height: TSizes.spaceBtwSections),

              ],
            ),
          ),
          const SizedBox(height: TSizes.spaceBtwItems / 2),

          TPromoCarouselSlider(),
          SizedBox(height: TSizes.spaceBtwSections ),
 
//popular products
          Padding(
            padding: const EdgeInsets.symmetric(horizontal:  TSizes.defaultSpace),
            child: TSectionHeading(title:'Popular Products',onPressed: (){
            Get.to(()=>const AllProducts());
            },),
          ),
          GridView.builder(
                      padding: const EdgeInsets.all(TSizes.defaultSpace),
          
            shrinkWrap: true,
            itemCount: 10,
            physics:NeverScrollableScrollPhysics(),
            gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisSpacing: TSizes.gridViewSpacing,
              mainAxisSpacing: TSizes.gridViewSpacing,
              mainAxisExtent: 288,
              
              crossAxisCount: 2),
             itemBuilder: (_,index){
          
              return  TProductCartVertical();
          
          
             }),


        ],
      ),
    );
  }
}
