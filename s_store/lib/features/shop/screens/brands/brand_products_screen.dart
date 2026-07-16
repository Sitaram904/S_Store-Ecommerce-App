import 'package:flutter/material.dart';
import 'package:s_store/common/widgets/appbar/appbar.dart';
import 'package:s_store/common/widgets/brands/brand_card.dart';
import 'package:s_store/common/widgets/products/sortable/sortable_product.dart';
import 'package:s_store/utils/constants/sizes.dart';

class BrandProductsScreen extends StatelessWidget {
  const BrandProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar:TAppbar(title: Text('Nike'),),

      body: SingleChildScrollView(
        child: Padding(padding:EdgeInsets.all(TSizes.defaultSpace),
        child: Column(
          children: [
            // brand details 
              const TBrandCard(showBorder: true,),
              const SizedBox(height: TSizes.spaceBtwSections,),
              TShortableProducts(),
              
          ],
        ),
        ),
      ),
    );
  }
}