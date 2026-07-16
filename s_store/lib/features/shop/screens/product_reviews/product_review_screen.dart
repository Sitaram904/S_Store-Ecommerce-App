import 'package:flutter/material.dart';
import 'package:s_store/common/widgets/appbar/appbar.dart';
import 'package:s_store/common/widgets/products/ratting_indicator/ratting_indicator.dart';
import 'package:s_store/features/shop/screens/product_reviews/widgets/ratting_product_indicator.dart';
import 'package:s_store/features/shop/screens/product_reviews/widgets/user_review_card.dart';
import 'package:s_store/utils/constants/sizes.dart';

class ProductReviewScreen extends StatelessWidget {
  const ProductReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TAppbar(title:Text('Reviews & Ratings'),),
      body: SingleChildScrollView(
     child: Padding(padding:EdgeInsets.all(TSizes.defaultSpace),

   child: Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
  Text('Historically, Iran wastries to use the name Iran, but the term Persian is still widely used for the culture, language, and historical civilization.'),
  SizedBox(height: TSizes.spaceBtwItems,),

  // overall product reviews 
   TOverallProductRatting(),
   TRattingBarIndicator(ratting: 3.5,),
    Text('12,822',style: Theme.of(context).textTheme.bodySmall),
  SizedBox(height: TSizes.spaceBtwSections,),

   UserReviewCard(),
   UserReviewCard(),
   UserReviewCard(),

  ],
)
,),
      ),
    );
  }
}
