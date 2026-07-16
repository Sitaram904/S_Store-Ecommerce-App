import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/instance_manager.dart';
import 'package:iconsax/iconsax.dart';
import 'package:readmore/readmore.dart';
import 'package:s_store/common/widgets/chips/choice_chip.dart';
import 'package:s_store/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:s_store/common/widgets/texts/section_heading.dart';
import 'package:s_store/common/widgets/texts/t_product_price_text.dart';
import 'package:s_store/common/widgets/texts/t_product_title_text.dart';
import 'package:s_store/features/shop/screens/product_reviews/product_review_screen.dart';
import 'package:s_store/utils/constants/colors.dart';
import 'package:s_store/utils/constants/sizes.dart';
import 'package:s_store/utils/helpers/helper_functions.dart';

class TProductAttributes extends StatelessWidget {
  const TProductAttributes({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFunctions.isDarkMode(context);

    return Column(
      children: [
        // selected attribute pricing and discription
        TRoundedContainer(
          
          backgroundColor: isDark ? TColors.darkerGrey : TColors.grey,
          child: Column(
            children: [
              // title price and stock status
              Row(
                children: [
                  TSectionHeading(title: 'vatiation', showActionButton: false),
                  const SizedBox(width: TSizes.spaceBtwItems),

                  Column(
                    children: [
                      Row(
                        children: [
                          // actual price
                          const TProductTitleText(
                            title: 'Price: ',
                            smallSize: true,
                          ),
                          Text(
                            '\$25',
                            style: Theme.of(context).textTheme.titleSmall!
                                .apply(decoration: TextDecoration.lineThrough),
                          ),
                          const SizedBox(width: TSizes.spaceBtwItems),
                          const TProductPriceText(
                            price: '20',
                            currencySign: '\$',
                          ),
                        ],
                      ),

                      // stock
                      Row(
                        children: [
                          // actual price
                          const TProductTitleText(
                            title: 'stock: ',
                            smallSize: true,
                          ),
                          Text(
                            'InStock',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),

              //  variation discription
              const TProductTitleText(
                maxLines: 4,
                smallSize: true,
                title:
                    'This is the Description of the product and it can go upto max 4 lines.',
              ),
            ],
          ),
        ),
        // attributs
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
                TSectionHeading(title: 'Colors',showActionButton: false),

            Wrap(
              spacing: 8,

              children: [
                SizedBox(height: TSizes.spaceBtwItems / 2),
              TChoiceChip(text:"Green", selected: false,onSelected: (v){},),
              TChoiceChip(text:"Blue", selected: false,onSelected: (v){},),
              TChoiceChip(text:"Red", selected: false,onSelected: (v){},),
          
              ],
            ),
          ],
        ),
        const SizedBox(height: TSizes.spaceBtwItems),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
                TSectionHeading(title: 'Size',showActionButton: false),

            Wrap(
              spacing: 8,
              children: [
                SizedBox(height: TSizes.spaceBtwItems / 2),
              TChoiceChip(text:"EU 34", selected: false,onSelected: (v){},),
              TChoiceChip(text:"EU 36", selected: true,onSelected: (v){},),
              TChoiceChip(text:"EU 38", selected: false,onSelected: (v){},),
          
              ],
            ),
          ],
        ),
        const SizedBox(height: TSizes.spaceBtwItems),
// checkout button 

        SizedBox(
          width: double.infinity,
          child: ElevatedButton(onPressed:(){}, child:const Text("Checkout")))
          ,
        const SizedBox(height: TSizes.spaceBtwItems ,),

          // discription 
                TSectionHeading(title: 'Description',showActionButton: false,),
        const SizedBox(height: TSizes.spaceBtwItems ,),

        ReadMoreText(
          'A produce description (or product description) is a marketing or informational text that explains what an item is, what it does, and why a customer should buy it. For agriculture, it highlights freshness, flavor, and farm origins. For manufactured goods, it focuses on features, materials, and benefits',
          trimLength: 2,
          trimMode: TrimMode.Line,
          trimCollapsedText: 'Show more',
          trimExpandedText: 'Less',
          moreStyle: const TextStyle(fontSize: 14,fontWeight:FontWeight.w800 ),
          lessStyle: const TextStyle(fontSize: 14,fontWeight:FontWeight.w800 ),
        ),

        // reviews

        const Divider(),
        const SizedBox(height: TSizes.spaceBtwItems,),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
           const TSectionHeading(title:'Reviews(199)', showActionButton: false,),

            IconButton(
              onPressed: (){Get.to(()=>ProductReviewScreen());},
              icon: Icon(Iconsax.arrow_right_3)),
          ],
        ),
        const SizedBox(height: TSizes.spaceBtwSections,)


          
      ],
    );
  }
}