import 'package:flutter/material.dart';
import 'package:s_store/features/shop/screens/product_details/widgets/bottom_add_to_cart_widget.dart';
import 'package:s_store/features/shop/screens/product_details/widgets/product_attributes.dart';
import 'package:s_store/features/shop/screens/product_details/widgets/product_detail_image_slider.dart';
import 'package:s_store/features/shop/screens/product_details/widgets/product_meta_data.dart';
import 'package:s_store/features/shop/screens/product_details/widgets/ratting_share_widget.dart';
import 'package:s_store/utils/constants/sizes.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // product image slider
            TProductDetailImageSlider(),

            // product  details 
            Padding(padding: EdgeInsets.only(right: TSizes.defaultSpace,bottom: TSizes.defaultSpace,left: TSizes.defaultSpace),
            child: Column(
              children: [
                // ratting and  sharebutton
                TRattingShare(),
                // price title and brand 
              const  SizedBox(height: TSizes.sm,),
                ProductMetaData(),

                // attributs 
                TProductAttributes()

              ],
            ),
            )
          ],
        ),
      ),
      bottomNavigationBar: TBottomAddToCartWidget(),
    );
  }
}
