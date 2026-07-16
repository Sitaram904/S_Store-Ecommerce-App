
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/route_manager.dart';
import 'package:get/state_manager.dart';
import 'package:get_storage/get_storage.dart';
import 'package:s_store/features/auth/screens/login/login_screen.dart';

class OnboardingController extends GetxController {
  static  OnboardingController get instance => Get.find();
// variables 
final pageController = PageController();
Rx<int>  currentPageIndex = 0.obs;

//update current page 
void updatePageIndicator (int index)=>currentPageIndex.value = index; 

//dot navigation click 

void dotNavigationClick(int index){
  pageController.jumpToPage(index);
}
 
 void nextPage()async{
  if(currentPageIndex.value==2){
    final storage = GetStorage();
  await  storage.write('isFirstTime', false);
Get.offAll(()=>LoginScreen ());
if(kDebugMode){
  debugPrint(storage.read('isFirstTime').toString());
 }
 
  }else{
 pageController.jumpToPage(currentPageIndex.value+1);
  }
 }

// skip
void skipPage(){
  pageController.jumpToPage(2);
}

}