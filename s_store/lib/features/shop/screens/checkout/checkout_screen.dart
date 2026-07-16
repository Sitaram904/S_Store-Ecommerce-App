import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:s_store/bottom_navigation_bar.dart';
import 'package:s_store/common/widgets/appbar/appbar.dart';
import 'package:s_store/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:s_store/common/widgets/products/cart/coupen_widget.dart';
import 'package:s_store/common/widgets/success/success_screen.dart';
import 'package:s_store/features/shop/screens/cart/widgets/cart_items.dart';
import 'package:s_store/features/shop/screens/checkout/widgets/billing_address.dart';
import 'package:s_store/features/shop/screens/checkout/widgets/billing_payment.dart';
import 'package:s_store/utils/constants/colors.dart';
import 'package:s_store/utils/constants/images_strings.dart';
import 'package:s_store/utils/constants/sizes.dart';
import 'package:s_store/utils/helpers/helper_functions.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
         final isDark = THelperFunctions.isDarkMode(context);

    return Scaffold(
    appBar: TAppbar(showBackArrow:true,title: Text('Order Reviews',style:Theme.of(context).textTheme.headlineSmall,),),
     body:SingleChildScrollView(
      child: Padding(padding:const EdgeInsets.all(TSizes.defaultSpace),
      child: Column(
        children: [
          // -- item cart 
          const  TCartItems(showAddRemoveButtons: false,),
          const SizedBox(height: TSizes.spaceBtwSections,),

          // coupon textfield 

         TCoupenCode(isDark: isDark),

          const SizedBox(height: TSizes.spaceBtwSections,),

          // billing section 
          TRoundedContainer(
            showBorder: true,
            padding: const EdgeInsets.all(TSizes.md),
            backgroundColor: isDark?TColors.dark:TColors.white,
            child: Column(
              children: [
                // pricing 
                TBillingPayment(),
          const SizedBox(height: TSizes.spaceBtwItems,),

          // divider 
          const Divider(),
          const SizedBox(height: TSizes.spaceBtwItems,),

          //  payment method 
          TBillingAddress(),
          const SizedBox(height: TSizes.spaceBtwItems,),

          // Address 

           





              ],
            ),
          )

          
        ],
      ),
      ),
     ),
     
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(TSizes.defaultSpace),
        child: ElevatedButton(onPressed:(){Get.to(()=> SuccessScreen(
          imageSuccess:TImages.successfulPaymentIcon,
          successTitle: 'Payment Success!', 
          
          successSubTitle:'Your item will be snipped soon!',
          onPressed: ()=>Get.offAll(()=>const TBottomNavigationBar())),
           );}
        , child:Text('Checkout \$259.0')),
      ),
    );
  }
}
