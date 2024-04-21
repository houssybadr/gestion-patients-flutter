import 'package:get/get.dart';
import '../controllers/buttomNav_Controller.dart';
import '../controllers/pendding_appointment_controller.dart';

class MainScreenBindings extends Bindings {

  @override
  void dependencies(){
    Get.put<BottomNavBarController>(BottomNavBarController());
    Get.put<PenddingAppointmentController>( PenddingAppointmentController(),permanent: false);

    //Get.lazyPut<MedicalHistoryScreenController>(() => PenddingAppointmentContr());
    //Get.lazyPut<NotificationsScreenController>(() => PenddingAppointmentContr());

  }
  
}