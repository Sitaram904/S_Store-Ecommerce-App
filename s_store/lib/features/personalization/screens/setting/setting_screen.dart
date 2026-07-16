import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/utils.dart';
import 'package:iconsax/iconsax.dart';
import 'package:s_store/common/widgets/appbar/appbar.dart';
import 'package:s_store/common/widgets/custom_shapes/containers/primary_header_container.dart';
import 'package:s_store/common/widgets/list_tiles/setting_menue_tile.dart';
import 'package:s_store/common/widgets/list_tiles/user_profile_tile.dart';
import 'package:s_store/common/widgets/texts/section_heading.dart';
import 'package:s_store/features/shop/screens/address/address.dart';
import 'package:s_store/features/shop/screens/cart/cart_screen.dart';
import 'package:s_store/features/shop/screens/order/oder_screen.dart';
import 'package:s_store/utils/constants/colors.dart';
import 'package:s_store/utils/constants/sizes.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // header 
            TPrimaryHeaderContainer(child:Column(
              children: [
              TAppbar(title:   Text('Account',style:Theme.of(context).textTheme.headlineMedium!.copyWith(color:TColors.white)),showBackArrow: false,),
                   // user prfile card
                  UserProfileTile(),
                const SizedBox(height: TSizes.spaceBtwSections),

               

                ],
            )),

             Padding(padding:EdgeInsets.all(TSizes.defaultSpace),
                child: Column(
                  children: [
                    // Account setting title
        const TSectionHeading(title:'Account Setting',showActionButton: false,),
                             const SizedBox(height: TSizes.spaceBtwItems),

              TSettingsMenuTile(onTap: (){Get.to(()=>UserAddressScreen());}, icon: Iconsax.safe_home, title: 'My Addresses', subTitle: 'Set shopping delivery address'),
              TSettingsMenuTile(onTap: (){Get.to(()=>CartScreen());}, icon: Iconsax.shopping_cart, title: 'My Cart', subTitle: 'Add, remove products and \nmove to checkout'),
              TSettingsMenuTile(onTap: (){Get.to(()=>OrderScreen());}, icon: Iconsax.bag_tick, title: 'My Orders', subTitle: 'In-progress and Completed Orders'),
              TSettingsMenuTile(onTap: (){}, icon: Iconsax.bank, title: 'Bank Account', subTitle: 'Withdraw balance to registered bank account'),
              TSettingsMenuTile(onTap: (){}, icon: Iconsax.discount_shape, title: 'My Coupons', subTitle: 'List of all the discounted coupons'),
              TSettingsMenuTile(onTap: (){}, icon: Iconsax.notification, title: 'Notifications', subTitle: 'Set any kind of notification message'),

              // app setting 

                             const SizedBox(height: TSizes.spaceBtwSections),

                 const   TSectionHeading(title:'App Settings',showActionButton: false,),
                             const SizedBox(height: TSizes.spaceBtwItems),

              TSettingsMenuTile(onTap: (){}, icon: Iconsax.security_card, title: 'Account Privacy', subTitle: 'Manage data usage and connected accounts'),
     TSettingsMenuTile(
      icon: Iconsax.location,
      title: 'Geolocation',
      subTitle: 'Set recommendation based on Location',
      trailling: Switch(value: true, onChanged: (value) {}),
      ), // TSettingsMenuTile
      TSettingsMenuTile(
      icon: Iconsax.security_user,
      title: 'Safe Mode',
      subTitle: 'Search result is safe for all ages',
      trailling: Switch(value: false, onChanged: (value) {}),
      ), // TSettingsMenuTile
      TSettingsMenuTile(
      icon: Iconsax.image,
      title: 'HD Image Quality',
      subTitle: 'Set image quality to be seen',
      trailling: Switch(value: false, onChanged: (value) {}),
      // TSettingsMenuT
      ),

      // log out
      SizedBox(height: TSizes.spaceBtwSections,),
      SizedBox(width: double.infinity,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: TColors.grey),
          
        ),
        onPressed:(){}, 
      child: const Text('Logout')),),
      SizedBox(height:TSizes.spaceBtwSections*2.5,)


                  ],
                ),
                )
            // body 
          ],
        ),
      ),
    );
  }
}