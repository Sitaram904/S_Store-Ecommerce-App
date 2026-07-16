
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:s_store/common/widgets/layouts/grid_layout.dart';
import 'package:s_store/common/widgets/products/product_cart/product_cart_vertical.dart';
import 'package:s_store/utils/constants/sizes.dart';

class TShortableProducts extends StatelessWidget {
  const TShortableProducts({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DropdownButtonFormField(
          items: ['Name','Higher Price','Lower Price','Sales','Newest','Popularity' ].map((option)=>
          DropdownMenuItem(
            value: option,
            child: Text(option),
            )).toList()
          ,
           onChanged:(value){ },
           decoration: InputDecoration(
            prefixIcon: Icon(Iconsax.sort) 
           ),
           ),
           const SizedBox(height:TSizes.spaceBtwSections,),
          //  products 
          TGridLayout(
            itemCount:8,
            itemBuilder: (_,index)=>const TProductCartVertical()
            ),
    
      ],
    );
  }
}