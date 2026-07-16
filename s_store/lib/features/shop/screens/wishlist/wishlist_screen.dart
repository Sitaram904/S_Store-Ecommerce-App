import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:iconsax/iconsax.dart';
import 'package:s_store/common/widgets/appbar/appbar.dart';
import 'package:s_store/common/widgets/icons/circular_icon.dart';
import 'package:s_store/common/widgets/layouts/grid_layout.dart';
import 'package:s_store/common/widgets/products/product_cart/product_cart_vertical.dart';
import 'package:s_store/features/shop/screens/home/home_screen.dart';
import 'package:s_store/utils/constants/sizes.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TAppbar(
        showBackArrow: false ,
        title:Text('WishList',style:Theme.of(context).textTheme.headlineMedium,),
      actions: [
        TCircularIcon(icon:Iconsax.add,onPressed: ()=>Get.to(()=>const HomeScreen()),)

      ],
      ),
      body: ListView(
        padding: EdgeInsetsGeometry.all(TSizes.defaultSpace),
        children: [
        
         TGridLayout(itemCount:5, itemBuilder:(_,index){
           return const TProductCartVertical();
         })
        
        ],
      ),
    );
  }
}