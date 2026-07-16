
import 'package:flutter/material.dart';
import 'package:s_store/features/shop/screens/product_reviews/widgets/project_indigator.dart';

class TOverallProductRatting extends StatelessWidget {
  const TOverallProductRatting({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(children: [
     Expanded(flex:3, child: Text('4.8',style: Theme.of(context).textTheme.displayLarge,)),
     Expanded(
       flex: 7,
       child: const Column(
         children: [
           TProgressIndactor(text: '5', value: 5.0,),
           TProgressIndactor(text: '4', value: 0.8,),
           TProgressIndactor(text: '3', value: 0.6,),
           TProgressIndactor(text: '2', value: 0.4,),
           TProgressIndactor(text: '1', value: 0.2,),
         ],
       ),
     )
    ],);
  }
}
