
import 'package:flutter/material.dart';

class TBottonSheetTheme{
  TBottonSheetTheme._();
  // light theme 
  static BottomSheetThemeData lightBottonSheetTheme= BottomSheetThemeData(
    showDragHandle: true,
    backgroundColor: Colors.white,
    modalBackgroundColor: Colors.white,
    constraints: const BoxConstraints(minWidth: double.infinity),
    shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(16)),

  );

  // dark theme 

static BottomSheetThemeData darkBottonSheetTheme= BottomSheetThemeData(
    showDragHandle: true,
    backgroundColor: Colors.black,
    modalBackgroundColor: Colors.black,
    constraints: const BoxConstraints(minWidth: double.infinity),
    shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(16)),

  );

}