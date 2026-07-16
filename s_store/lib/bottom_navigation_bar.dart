import 'package:flutter/material.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/state_manager.dart';
import 'package:iconsax/iconsax.dart';
import 'package:s_store/features/personalization/screens/setting/setting_screen.dart';
import 'package:s_store/features/shop/screens/home/home_screen.dart';
import 'package:s_store/features/shop/screens/store/store_screen.dart';
import 'package:s_store/features/shop/screens/wishlist/wishlist_screen.dart';
import 'package:s_store/utils/constants/colors.dart';
import 'package:s_store/utils/helpers/helper_functions.dart';

class TBottomNavigationBar extends StatelessWidget {
  const TBottomNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
   final controller =  Get.put(BottomNavigationController());
    final isDark =THelperFunctions.isDarkMode(context);

    return Scaffold(
      body: Obx(()=>
      controller.screens[controller.selectedIndex.value],
      ),
      resizeToAvoidBottomInset: false,
      bottomNavigationBar: 
           Obx(()=>Container(
            decoration: BoxDecoration(
              color: !isDark ?TColors.white:TColors.black ,
              border: Border(top: BorderSide(color: isDark?TColors.darkerGrey:TColors.softGrey,width:2)),
             borderRadius: BorderRadius.horizontal(right:Radius.circular(20),left:Radius.circular(20),)
            ),
            // margin: EdgeInsets.only(bottom: 20,left: 20,right: 20),
             child: NavigationBar(
                         elevation: 0,
                         backgroundColor: Colors.transparent,
                         indicatorColor: isDark ?TColors.darkerGrey:TColors.primary.withAlpha(50) ,

                         selectedIndex: controller.selectedIndex.value,
                         onDestinationSelected: (index)=>controller.selectedIndex.value=index,
                         destinations:const[
                        NavigationDestination(icon:Icon(Iconsax.home), label: 'home'),
                        NavigationDestination(icon:Icon(Iconsax.shop), label: 'Store'),
                        NavigationDestination(icon:Icon(Iconsax.heart), label: 'Wishlist'),
                        NavigationDestination(icon:Icon(Iconsax.user), label: 'Profile'),
                       ]),
           ),
           ),
      
    );
  }
}


class BottomNavigationController extends GetxController{
  final Rx<int> selectedIndex = 0.obs;
  final screens =const [
    HomeScreen(),
    StoreScreen(),
    FavouriteScreen(),
    SettingScreen(),
  ];

}