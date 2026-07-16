
import 'package:flutter/material.dart';
import 'package:s_store/common/widgets/products/cart/add_remove_botton.dart';
import 'package:s_store/common/widgets/products/cart/cart_items.dart';
import 'package:s_store/common/widgets/texts/t_product_price_text.dart';
import 'package:s_store/utils/constants/sizes.dart';
import 'package:s_store/utils/helpers/helper_functions.dart';

class TCartItems extends StatelessWidget {
  const TCartItems({
    super.key,
    this.showAddRemoveButtons=true,
  });

  final bool showAddRemoveButtons;

  @override
  Widget build(BuildContext context) {
     final isDark = THelperFunctions.isDarkMode(context);

    return ListView.separated(
      padding: EdgeInsets.all(TSizes.defaultSpace),
      shrinkWrap: true,
       itemCount: 2,
      separatorBuilder:(_,_)=>const SizedBox(height: TSizes.spaceBtwSections,),
      itemBuilder:(_,index)=> 
      
      Column(
      children: [
        // cart items 
        TCartItem(),
        if(showAddRemoveButtons)const SizedBox(height: TSizes.spaceBtwItems),
       if(showAddRemoveButtons)        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
      // add remove buttons 
    
            Row(
              children: [
      const SizedBox(width: 70,),
    
                ProductQuantityAddRemove(isDark: isDark),
              ],
            ),
                TProductPriceText(price:'259'),
    
          ],
        )
    
      ],
    ), 
    );
  }
}
