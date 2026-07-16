import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:s_store/common/widgets/appbar/appbar.dart';
import 'package:s_store/features/shop/screens/cart/widgets/cart_items.dart';
import 'package:s_store/features/shop/screens/checkout/checkout_screen.dart';
import 'package:s_store/utils/constants/sizes.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key, this.showAddRemoveButtons=true});
 final bool showAddRemoveButtons;



  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: TAppbar(
        showBackArrow: true,
        title:Text('Cart',style:Theme.of(context).textTheme.headlineSmall,),),
      body: TCartItems(),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(TSizes.defaultSpace),
        child: ElevatedButton(onPressed:(){Get.to(()=>const CheckoutScreen());}
        , child:Text('Checkout \$259.0')),
      ),
    );
  }
}
