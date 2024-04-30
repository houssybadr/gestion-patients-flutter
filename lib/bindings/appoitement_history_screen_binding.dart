import 'package:get/get.dart';
import '../controllers/add_report_screen_controller.dart';
import '../controllers/apoitment_history_screen_controller.dart';
import '../controllers/pendding_appointment_controller.dart';

class AppointementHistoryScreenBinding extends Bindings {

  @override
  void dependencies(){
    Get.put<AppoitmentHistoryScreenController>(AppoitmentHistoryScreenController());
    Get.put<PenddingAppointmentController>( PenddingAppointmentController(),permanent: false);
        Get.put(AddReportScreenControler());


  }
  
}