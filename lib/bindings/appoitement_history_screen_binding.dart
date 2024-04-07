import 'package:get/get.dart';
import '../controllers/apoitment_history_screen_controller.dart';

class AppointementHistoryScreenBinding extends Bindings {

  @override
  void dependencies(){
    Get.put<AppoitmentHistoryScreenController>(AppoitmentHistoryScreenController());

  }
  
}