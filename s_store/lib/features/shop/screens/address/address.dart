import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/instance_manager.dart';
import 'package:iconsax/iconsax.dart';
import 'package:s_store/common/widgets/appbar/appbar.dart';
import 'package:s_store/features/shop/screens/address/add_new_address.dart';
import 'package:s_store/features/shop/screens/address/widgets/single_address.dart';
import 'package:s_store/utils/constants/colors.dart';
import 'package:s_store/utils/constants/sizes.dart';

class UserAddressScreen extends StatelessWidget {
  const UserAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: TAppbar(title:Text('Addresses',style:Theme.of(context).textTheme.headlineSmall,),),

         body: const SingleChildScrollView(
        child: Padding(padding: EdgeInsets.all(TSizes.defaultSpace),
        child: Column(
            children: [
               TSingleAddress(isSelectedAddress:true),
               TSingleAddress(isSelectedAddress:false)
            ],
        ),
        ),
      ),
            

        floatingActionButton:FloatingActionButton(
            backgroundColor: TColors.primary,
            onPressed:(){
            Get.to(()=>AddNewAddressScreen());
        },
        child: Icon(Iconsax.add,color: TColors.white,),
        
        ),
     
    
    );
  }
}