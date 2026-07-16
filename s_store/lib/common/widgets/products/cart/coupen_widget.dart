
import 'package:flutter/material.dart';
import 'package:s_store/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:s_store/utils/constants/colors.dart';
import 'package:s_store/utils/constants/sizes.dart';

class TCoupenCode extends StatelessWidget {
  const TCoupenCode({
    super.key,
    required this.isDark,
  });

  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return TRoundedContainer(
     showBorder: true,
     backgroundColor: isDark?TColors.dark:TColors.white,
     padding: const EdgeInsets.only(top: TSizes.sm,bottom: TSizes.sm,right: TSizes.sm,left: TSizes.md),
     child: Row(children: [
       Flexible(
         child: TextFormField(
           decoration: const InputDecoration(
             hintText: 'Have a promo code ?',
             focusedBorder:InputBorder.none,
             enabledBorder:InputBorder.none,
             errorBorder:InputBorder.none,
             disabledBorder:InputBorder.none,
    
           ),
         ),
    
       ),
    
    
       // buutton 
       SizedBox(
         width: 80,
         child: ElevatedButton(
           style: ElevatedButton.styleFrom(
             foregroundColor: isDark?TColors.grey:TColors.darkGrey,
             backgroundColor: Colors.grey.withAlpha(51),
             side: BorderSide(color:Colors.grey.withAlpha(25))
           ),
           onPressed:(){}, child:Text('Apply')))
     ],),
     );
  }
}