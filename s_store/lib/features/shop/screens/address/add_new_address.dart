import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:s_store/common/widgets/appbar/appbar.dart';
import 'package:s_store/utils/constants/sizes.dart';

class AddNewAddressScreen extends StatelessWidget {
  const AddNewAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TAppbar(title:Text('Add new Address'),),
      body: SingleChildScrollView(
        child:Padding(padding: EdgeInsets.all(TSizes.defaultSpace),
        child: Form(
          child: Column(
            spacing: TSizes.spaceBtwInputFields,
            children: [
              TextFormField(
                decoration: const InputDecoration(
                  prefixIcon: Icon(Iconsax.user),
                  labelText: 'Name'

                ),
              ),

                   TextFormField(
                decoration: const InputDecoration(
                  prefixIcon: Icon(Iconsax.mobile),
                  labelText: 'Phone Number'

                ),
              ),

              Row(
                spacing: TSizes.spaceBtwInputFields,
                children: [
                         Expanded(
                           child: TextFormField(
                                           decoration: const InputDecoration(
                                             prefixIcon: Icon(Iconsax.building_31),
                                             labelText: 'Street'
                           
                                           ),
                                         ),
                         ),

                   Expanded(
                     child: TextFormField(
                                     decoration: const InputDecoration(
                                       prefixIcon: Icon(Iconsax.code),
                                       labelText: 'Postal Code'
                     
                                     ),
                                   ),
                   ),


                ],
              ),

                 Row(
                spacing: TSizes.spaceBtwInputFields,
                children: [
                         Expanded(
                           child: TextFormField(
                                           decoration: const InputDecoration(
                                             prefixIcon: Icon(Iconsax.building),
                                             labelText: 'City'
                           
                                           ),
                                         ),
                         ),

                   Expanded(
                     child: TextFormField(
                                     decoration: const InputDecoration(
                                       prefixIcon: Icon(Iconsax.activity),
                                       labelText: 'State'
                     
                                     ),
                                   ),
                   ),
                   

                ],
              ),

               TextFormField(
                                           decoration: const InputDecoration(
                                             prefixIcon: Icon(Iconsax.global),
                                             labelText: 'Country'
                           
                                           ),
                                         ),
                                                       const SizedBox(),

                                         SizedBox(
                                          width: double.infinity,
                                          child:ElevatedButton(onPressed:(){}, child:Text('Save')),
                                         )
              
            ],
          ),
        ),
        ),
      ),
    );
  }
}