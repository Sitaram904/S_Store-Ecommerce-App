import 'package:flutter/material.dart';
import 'package:readmore/readmore.dart';
import 'package:s_store/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:s_store/common/widgets/products/ratting_indicator/ratting_indicator.dart';
import 'package:s_store/utils/constants/colors.dart';
import 'package:s_store/utils/constants/images_strings.dart';
import 'package:s_store/utils/constants/sizes.dart';
import 'package:s_store/utils/helpers/helper_functions.dart';

class UserReviewCard extends StatelessWidget {
  const UserReviewCard({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFunctions.isDarkMode(context);

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                CircleAvatar(backgroundImage: AssetImage(TImages.clothIcon),),
                const SizedBox(width: TSizes.spaceBtwItems,),
                Text('John Doe',style:Theme.of(context).textTheme.titleLarge,)
              ],
            ),
            IconButton(onPressed:(){},
             icon: Icon(Icons.more_vert))
          ],
        ),
                const SizedBox(height: TSizes.spaceBtwItems,),
        
        // review 
        Row(
          children: [
            TRattingBarIndicator(ratting: 4),
                const SizedBox(width: TSizes.spaceBtwItems,),
            Text('01 Nov, 2023',style:Theme.of(context).textTheme.bodyMedium,)
          ],
        ),
                const SizedBox(height: TSizes.spaceBtwItems,),
             ReadMoreText(
              'If youre building an e-commerce app, review number usually means the total number of customer reviews a product has received',
              trimLength: 1,
              trimMode: TrimMode.Line,
              trimExpandedText:' Show more ',
              trimCollapsedText:' Show less ',
              
             ),
                const SizedBox(height: TSizes.spaceBtwItems,),
            //  company review 
            TRoundedContainer(
              backgroundColor: isDark?TColors.darkGrey:TColors.grey,
              child: Padding(padding: EdgeInsets.all(TSizes.md),
              child: Column(
                children: [
                  
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
            Text("S'Store",style:Theme.of(context).textTheme.titleMedium,),
            Text("02 Nov, 2023",style:Theme.of(context).textTheme.bodyMedium,),
                    
                  ],),
                         const SizedBox(height: TSizes.spaceBtwItems,),
             ReadMoreText(
              'If youre building an e-commerce app, review number usually means the total number of customer reviews a product has received',
              trimLength: 1,
              trimMode: TrimMode.Line,
              trimExpandedText:' Show more ',
              trimCollapsedText:' Show less ',
              moreStyle: TextStyle(color: TColors.primary,fontWeight:FontWeight.bold,fontSize: 14),
              lessStyle: TextStyle(color: TColors.primary,fontWeight:FontWeight.bold,fontSize: 14),
             ),
                ],
              ),
              ),
            ),
                const SizedBox(height: TSizes.spaceBtwSections,),

      ],
    );
  }
}