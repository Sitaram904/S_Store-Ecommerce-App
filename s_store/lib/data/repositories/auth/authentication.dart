
import 'package:flutter/foundation.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/route_manager.dart';
import 'package:get_storage/get_storage.dart';
import 'package:s_store/features/auth/screens/login/login_screen.dart';
import 'package:s_store/features/auth/screens/onboarding/onboarding.dart';

class AuthenticationRepository extends GetxController {

static AuthenticationRepository get instance => Get.find();
// variables 
final deviceStorage = GetStorage();
// call from main.dart on app launch
@override
  void onReady() {
     
    FlutterNativeSplash.remove();
    screenRedirect();
  }

//   function to show relevant screen 
void screenRedirect()async{
await deviceStorage.write('isFirstTime',true);
await deviceStorage.read('isFirstTime')!=true?Get.offAll(()=>LoginScreen()):Get.offAll(()=>Onboarding());
if(kDebugMode){
  debugPrint(deviceStorage.read('isFirstTime').toString());
 }
 
}

}