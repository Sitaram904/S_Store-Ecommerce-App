import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:s_store/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:s_store/utils/constants/colors.dart';
import 'package:s_store/utils/constants/sizes.dart';
import 'package:s_store/utils/helpers/helper_functions.dart';

class TOrderListItems extends StatelessWidget {
  const TOrderListItems({super.key});

  @override
  Widget build(BuildContext context) {
         final isDark = THelperFunctions.isDarkMode(context);

    return ListView.separated(
      shrinkWrap: true,
      itemCount: 10,
      separatorBuilder:(_,_)=>const SizedBox(height: TSizes.spaceBtwItems,),

      itemBuilder:(_,index) {
        return TRoundedContainer(
          showBorder: true,
          
          backgroundColor:isDark?TColors.dark:TColors.light ,
          child: Column(
                mainAxisSize: MainAxisSize.min,
            
            children: [
              // row 1 
            Row(children: [
              // icon 
             const  Icon(Iconsax.ship),
             const  SizedBox(width: TSizes.spaceBtwItems/2,),
        
              // status and data 
        
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Processing',
                    style:Theme.of(context).textTheme.bodyLarge!.apply(
                        color: TColors.primary,
                        fontWeightDelta:1
                    ),
                    ),
                    Text('07 Nov 2026',
                    style:Theme.of(context).textTheme.headlineSmall,
                    )
                  ],
                ),
              ),
            IconButton(onPressed:(){}, icon:const Icon(Iconsax.arrow_right_34,size: TSizes.iconSm,))
        
              // row 2 
        
            ],),
        
        const SizedBox(height:TSizes.spaceBtwItems,),
        
            Row(
        
              children: [
                Expanded(
                  child: Row(children: [
                    // icon 
                   const  Icon(Iconsax.tag),
                   const  SizedBox(width: TSizes.spaceBtwItems/2,),
                  
                    // status and data 
                  
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Shipping Date',
                          style:Theme.of(context).textTheme.labelMedium,),
                          Text('[#256f2]',
                          style:Theme.of(context).textTheme.titleMedium,
                          )
                        ],
                      ),
                    ),
                  
                  ],),
                ),
        
        
                Expanded(
                  child: Row(children: [
                    // icon 
                   const  Icon(Iconsax.calendar),
                   const  SizedBox(width: TSizes.spaceBtwItems/2,),
                  
                    // status and data 
                  
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Shipping Date',
                          style:Theme.of(context).textTheme.labelMedium,),
                          Text('03 Feb 2026',
                          style:Theme.of(context).textTheme.titleMedium,
                          )
                        ],
                      ),
                    ),
                  
                  ],),
                ),
              ],
            ),
        
          ],),
        );
      }
    );
  }
}