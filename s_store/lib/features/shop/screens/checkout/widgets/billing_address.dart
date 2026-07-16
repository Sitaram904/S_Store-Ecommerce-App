import 'package:flutter/material.dart';
import 'package:s_store/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:s_store/common/widgets/texts/section_heading.dart';
import 'package:s_store/utils/constants/colors.dart';
import 'package:s_store/utils/constants/images_strings.dart';
import 'package:s_store/utils/constants/sizes.dart';
import 'package:s_store/utils/helpers/helper_functions.dart';

class TBillingAddress extends StatelessWidget {
  const TBillingAddress({super.key});

  @override
  Widget build(BuildContext context) {
         final isDark = THelperFunctions.isDarkMode(context);

    return Column(
      children: [
        TSectionHeading(
        title:'Payment Method',
        buttonTitle: 'Change',
        onPressed: (){},
        ),
          const SizedBox(height: TSizes.spaceBtwItems,),

          Row(
            children: [
              TRoundedContainer(
                width: 60,
                height: 35,
                backgroundColor:isDark?TColors.light:TColors.white ,
                padding: const EdgeInsets.all(TSizes.sm),
                child:const Image(image:AssetImage(TImages.paypal),fit: BoxFit.contain,),
              ),
              const SizedBox(width: TSizes.spaceBtwItems/2,),
              Text('Paypal',style:Theme.of(context).textTheme.bodyLarge ,)
            ],
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TSectionHeading(
                      title:'Shipping Address',
                      buttonTitle: 'Change',
                      onPressed: (){},
                      ),
              Text('Anamanager,Kathmandu',style:Theme.of(context).textTheme.bodyLarge ,),
                const SizedBox(height: TSizes.spaceBtwItems/2,),

              Row(children: [
                const Icon(Icons.phone,color: Colors.grey,size:16,),
                const SizedBox(width: TSizes.spaceBtwItems,),
                Text('+977-981826332',style:Theme.of(context).textTheme.bodyMedium ,)
              ],),
                const SizedBox(height: TSizes.spaceBtwItems/2,),

              Row(children: [
                const Icon(Icons.location_history,color: Colors.grey,size:16,),
                const SizedBox(width: TSizes.spaceBtwItems,),
                Expanded(child: Text('South Lina, Maina 83990, NPA',style:Theme.of(context).textTheme.bodyMedium ,softWrap: true,))
              ],)


            ],
          ),
          const SizedBox(height: TSizes.spaceBtwItems,),
        




      ],
    );
  }
}