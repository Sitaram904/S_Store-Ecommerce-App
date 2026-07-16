import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:s_store/common/widgets/appbar/appbar.dart';
import 'package:s_store/common/widgets/images/tcircular_image.dart';
import 'package:s_store/common/widgets/texts/section_heading.dart';
import 'package:s_store/features/personalization/screens/profile/widgets/profile_menue.dart';
import 'package:s_store/utils/constants/images_strings.dart';
import 'package:s_store/utils/constants/sizes.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:TAppbar(title:Text('Profile',style: Theme.of(context).textTheme.headlineMedium,),),
      body: SingleChildScrollView(
        child: Padding(padding: EdgeInsets.all(TSizes.defaultSpace),
        child: Column(
         
          children: [
            SizedBox(
              width: double.infinity,
              child: Column(
                children: [
              TCircularImage(image:TImages.user,width: 80,height: 80,overlayColor: Colors.transparent,),
                        TextButton(onPressed: (){}, child:  Text('Change Profile Picture',style:Theme.of(context).textTheme.bodySmall ,)),
                      
                ],
              ),
            ),

             const SizedBox(height: TSizes.spaceBtwItems/2,),
            const Divider(),
            const SizedBox(height: TSizes.spaceBtwItems),
            TSectionHeading(title:'Profile Information',showActionButton: false,),
            const SizedBox(height: TSizes.spaceBtwItems),
            TProfileMenue(title:'Name',value:'Jasmin Trump',onTap:(){},),
            TProfileMenue(title:'UserName',value:'Jasm23',onTap:(){},),
            const SizedBox(height: TSizes.spaceBtwItems),
            const Divider(),
            const SizedBox(height: TSizes.spaceBtwItems),
            TSectionHeading(title:'Personal Information',showActionButton: false,),

            TProfileMenue(title: 'User ID', value: '45689' ,iconData:Iconsax.copy, onTap: () {}),
             TProfileMenue(title: 'E-mail', value: 'jasmin23@gmail.com', onTap: () {}),
             TProfileMenue(title: 'PhoneNumber', value: '+92-317-8059528', onTap: () {}),
             TProfileMenue(title: 'Gender', value: 'Male', onTap: () {}),
             TProfileMenue(title: 'Date of Birth', value: '10 Oct, 1994', onTap: () {}),
             const Divider(),
             const SizedBox(height: TSizes. spaceBtwItems),

             Center(
             child: TextButton(
             onPressed: (){} ,
             child: const Text('Close Account', style: TextStyle(color: Colors.red)),
             ), // TextButton
             ), // Center
                       
          

          
                    ],),
        ),
      ),
    );
  }
}
