import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:s_store/utils/constants/colors.dart';
import 'package:s_store/utils/constants/sizes.dart';
import 'package:s_store/utils/device/device_utility.dart';
import 'package:s_store/utils/helpers/helper_functions.dart';

class TAppbar extends StatelessWidget implements PreferredSizeWidget {
  const TAppbar({super.key, this.title, this.leadingIcon, this.actions, this.leadingOnPressed,  this.showBackArrow=true});
  final Widget? title; 
  final bool showBackArrow;
  final IconData? leadingIcon;
  final List<Widget>? actions;
  final VoidCallback? leadingOnPressed;

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFunctions.isDarkMode(context);

    return Padding(padding:const EdgeInsets.symmetric(horizontal: TSizes.md),
    child:AppBar(
    elevation: 0,
  
    backgroundColor:Colors.transparent,
      automaticallyImplyLeading: false,
      leading:showBackArrow?IconButton(onPressed:()=>Get.back(),
       icon: Icon(Iconsax.arrow_left,color: isDark?TColors.white:TColors.dark ,)): leadingIcon !=null ?  IconButton(onPressed:leadingOnPressed,
       icon:Icon(leadingIcon,
       color: isDark?TColors.white:TColors.dark,
       )):null,
       title: title,
       actions: actions,
    ),
    );
  }
  
  @override

  Size get preferredSize => Size.fromHeight(TDeviceUtils.getAppBarHeight());
}