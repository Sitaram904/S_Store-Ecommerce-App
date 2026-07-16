
import 'package:flutter/material.dart';
import 'package:s_store/utils/constants/colors.dart';

class TCheckboxTheme {
  TCheckboxTheme._();

  // light theme
  static CheckboxThemeData lightcheckboxTheme = CheckboxThemeData(
    shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(4)),
    checkColor: WidgetStateProperty.resolveWith((states){
      if(states.contains(WidgetState.selected)){
        return Colors.white;
      }else{
        return Colors.black;
      }
    }),
    fillColor: WidgetStateProperty.resolveWith((states){
      if(states.contains(WidgetState.selected)){
        return TColors.primary;
      }else{
        return Colors.transparent;
      }
    })


  );


  // dark theme
  static CheckboxThemeData darkcheckboxTheme = CheckboxThemeData(
    shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(4)),
    checkColor: WidgetStateProperty.resolveWith((states){
      if(states.contains(WidgetState.selected)){
        return Colors.white;
      }else{
        return Colors.black;
      }
    }),
    fillColor: WidgetStateProperty.resolveWith((states){
      if(states.contains(WidgetState.selected)){
        return TColors.primary;
      }else{
        return Colors.transparent;
      }
    })


  );
}