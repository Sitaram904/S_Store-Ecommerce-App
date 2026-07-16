import 'package:flutter/material.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:s_store/utils/constants/images_strings.dart';
import 'package:s_store/utils/popups/exports.dart';

class SignupController extends GetxController {
  static SignupController get instance => Get.find();

  //variables 
  final email = TextEditingController();
  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final userName = TextEditingController();
  final phoneNumber = TextEditingController();
  final password = TextEditingController();
  GlobalKey<FormState> signupFormKey = GlobalKey<FormState>();

  // signpu 
  Future<void> signup() async{
    try{
      // start loading
      TFullScreenLoader.openLoadingDialog('We are processing your information...',TImages.docerAnimation);
      
      // check internet connectivity
  
    }catch(e){
      debugPrint(e.toString());
    }
  }
  
}