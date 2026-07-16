import 'package:flutter/material.dart';
import 'package:s_store/utils/constants/sizes.dart';

class TBillingPayment extends StatelessWidget {
  const TBillingPayment({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Subtotal',style: Theme.of(context).textTheme.bodyMedium,),
            Text('\$256.0',style: Theme.of(context).textTheme.bodyMedium,),

          ],
        ),

                  const SizedBox(height: TSizes.sm,),
          // shipping  fee

            Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Shipping Fee',style: Theme.of(context).textTheme.bodyMedium,),
            Text('\$6.0',style: Theme.of(context).textTheme.labelLarge,),

          ],
        ),
                  const SizedBox(height: TSizes.sm,),
          // Tax fee

            Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Tax Fee',style: Theme.of(context).textTheme.bodyMedium,),
            Text('\$6.0',style: Theme.of(context).textTheme.labelLarge,),

          ],
        ),
                  const SizedBox(height: TSizes.sm,),
          // Order Total

            Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Order Total',style: Theme.of(context).textTheme.bodyMedium,),
            Text('\$6.0',style: Theme.of(context).textTheme.titleMedium,),

          ],
        ),


      ],
    );
  }
}