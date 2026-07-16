import 'package:flutter/material.dart';
import 'package:s_store/common/widgets/appbar/appbar.dart';
import 'package:s_store/features/shop/screens/order/widgets/order_list.dart';
import 'package:s_store/utils/constants/sizes.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //appBar 
      appBar: TAppbar(title:Text('My Orders',style: Theme.of(context).textTheme.headlineSmall,),),
      body: Padding(padding:const EdgeInsets.all(TSizes.defaultSpace),
      // orders 
      child: TOrderListItems(),
      ),
    );
  }
}