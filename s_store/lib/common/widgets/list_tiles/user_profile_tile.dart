import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/instance_manager.dart';
import 'package:iconsax/iconsax.dart';
import 'package:s_store/common/widgets/images/tcircular_image.dart';
import 'package:s_store/features/personalization/screens/profile/profile_screen.dart';
import 'package:s_store/utils/constants/colors.dart';
import 'package:s_store/utils/constants/images_strings.dart';

class UserProfileTile extends StatelessWidget {
  const UserProfileTile({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
                    leading: TCircularImage(overlayColor:Colors.transparent, image:TImages.user,width: 50,height: 50,backgroundColor: Colors.black,padding: 0,),
                    title: Text('Jasmin Trump',style: Theme.of(context).textTheme.headlineSmall!.copyWith(color:TColors.white)),
                    subtitle: Text('jsamin23@gmail.com',style: Theme.of(context).textTheme.bodyMedium!.copyWith(color:TColors.white)),
                    trailing: IconButton(onPressed:(){Get.to(()=>ProfileScreen());}
                    , icon:Icon(Iconsax.edit,color: TColors.white,)),

                   );
  }
}