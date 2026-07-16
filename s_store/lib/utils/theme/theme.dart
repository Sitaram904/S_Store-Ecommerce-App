
import 'package:flutter/material.dart';
import 'package:s_store/utils/constants/colors.dart';
import 'package:s_store/utils/theme/custom/appbar_theme.dart';
import 'package:s_store/utils/theme/custom/btnsheet_theme.dart';
import 'package:s_store/utils/theme/custom/checkbox_theme.dart';
import 'package:s_store/utils/theme/custom/chip_theme.dart';
import 'package:s_store/utils/theme/custom/elevated_btn_theme.dart';
import 'package:s_store/utils/theme/custom/outlines_btn_theme.dart';
import 'package:s_store/utils/theme/custom/text_theme.dart';
import 'package:s_store/utils/theme/custom/textformfield_theme.dart';

class TAppTheme{
    const TAppTheme._();

  // light theme 
    static ThemeData lightTheme = ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: TColors.pureWhite,
      fontFamily:'Poppins',
      primaryColor:TColors.primary,
      brightness: Brightness.light,
      textTheme:TTextTheme.lightTextTheme,
      chipTheme: TChipTheme.lightChipTheme,
      appBarTheme:TAppbarTheme.lightAppbarTheme,
      checkboxTheme: TCheckboxTheme.lightcheckboxTheme,
      bottomSheetTheme: TBottonSheetTheme.lightBottonSheetTheme,
      elevatedButtonTheme:ElevatedBtnTheme.lightElevatedBtnTheme,
      outlinedButtonTheme: TOutlinesBtnTheme.lightOutlineButtonTheme,
      inputDecorationTheme:TTextFormFieldTheme.lightInputDecorationTheme,
    
      
    );

  // darlk theme 
    static ThemeData darkTheme = ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor:TColors.dark,
      fontFamily:'Poppins',
      primaryColor:TColors.primary,
      brightness: Brightness.dark,
      textTheme:TTextTheme.darkTextTheme,
      chipTheme: TChipTheme.darkChipTheme,
      appBarTheme:TAppbarTheme.darkAppbarTheme,
      checkboxTheme: TCheckboxTheme.darkcheckboxTheme,
      bottomSheetTheme: TBottonSheetTheme.darkBottonSheetTheme,
      elevatedButtonTheme:ElevatedBtnTheme.darkElevatedBtnTheme,
      outlinedButtonTheme: TOutlinesBtnTheme.darkOutlineButtonTheme,
      inputDecorationTheme:TTextFormFieldTheme.darkInputDecorationTheme,
      
    
      
    );

  
}