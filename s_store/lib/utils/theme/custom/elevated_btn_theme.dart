import 'package:flutter/material.dart';
import 'package:s_store/utils/constants/colors.dart';

class ElevatedBtnTheme {
  ElevatedBtnTheme._();

  // light theme 
  static ElevatedButtonThemeData lightElevatedBtnTheme =
      ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          foregroundColor: Colors.white,
          backgroundColor: TColors.primary,
          disabledForegroundColor: Colors.grey,
          disabledBackgroundColor: Colors.grey,
          side: const BorderSide(color: TColors.primary),
          padding: const EdgeInsets.symmetric(vertical: 18),
          textStyle:const TextStyle(fontSize: 16,color: Colors.white,fontWeight: FontWeight.w600),
          shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12)),

        )
      );

      // dark theme 

  static ElevatedButtonThemeData darkElevatedBtnTheme =
      ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          foregroundColor: Colors.white,
          backgroundColor: TColors.primary,
          disabledForegroundColor: Colors.grey,
          disabledBackgroundColor: Colors.grey,
          side: const BorderSide(color:TColors.primary),
          padding: const EdgeInsets.symmetric(vertical: 18),
          textStyle:const TextStyle(fontSize: 16,color: Colors.white,fontWeight: FontWeight.w600),
          shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12)),

        )
      );     
}
