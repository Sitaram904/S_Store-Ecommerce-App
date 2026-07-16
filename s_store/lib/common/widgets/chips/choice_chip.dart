import 'package:flutter/material.dart';
import 'package:s_store/common/widgets/custom_shapes/containers/circular_container.dart';
import 'package:s_store/utils/constants/colors.dart';
import 'package:s_store/utils/helpers/helper_functions.dart';

class TChoiceChip extends StatelessWidget {
  const TChoiceChip({
    super.key,
    required this.text,
    required this.selected,
    this.onSelected,
  });
  final String text;
  final bool selected;
  final void Function(bool)? onSelected;

  @override
  Widget build(BuildContext context) {
    final isColor = THelperFunctions.getColor(text);
    return 
    
    Theme(
      data: Theme.of(context).copyWith(canvasColor:Colors.transparent),
      child: ChoiceChip(
        elevation: 0,
        label: isColor != null ? const SizedBox() : Text(text),
        selected: selected,
        
        onSelected: onSelected,
        labelStyle: TextStyle( color: selected ? TColors.white : null),
        avatar: THelperFunctions.getColor(text) != null
            ? TCircularContainer(
                width: 50,
                height: 50,
                backgroundColor: THelperFunctions.getColor(text)!,
              ) 
            : null,
        labelPadding: isColor != null
            ? const EdgeInsets.all(0)
            : null, // Make icon
        padding: isColor != null ? const EdgeInsets.all(0) : null,
        shape: isColor != null ? const CircleBorder() : null,
        backgroundColor: isColor != null
            ? THelperFunctions.getColor(text)
            : null,
      ),
    ); // ChoiceChip
  }
} 
