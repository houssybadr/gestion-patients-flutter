import 'package:get/get.dart';

class AppoitmentHistoryScreenController extends GetxController {
  late Type _type;

  Type get type => _type;

  void canceledAppointements() {
    _type = Type.canceled;
    update();
  }

  void attendedAppoitments() {
    _type = Type.attended;
    update();
  }
}

enum Type { attended, canceled }
