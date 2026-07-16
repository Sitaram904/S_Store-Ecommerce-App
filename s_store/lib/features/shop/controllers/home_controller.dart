
import 'package:get/get_instance/get_instance.dart';
import 'package:get/state_manager.dart';

class THomeController extends GetxController{
 static THomeController get instance => Get.find<THomeController>();

 final carouselCounter = 0.obs;

 void updatePageIndicator(int index){
   carouselCounter.value = index;
 }

}