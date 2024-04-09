import 'package:get/get.dart';
import '../controllers/add_appointment_controller.dart';

class AddApoitementScreenBinding extends Bindings {

  @override
  void dependencies(){

    Get.put(AddAppointementController());
  }
  
}