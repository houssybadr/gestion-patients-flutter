import 'package:get/get.dart';

class PenddingAppointmentController extends GetxController {
  Map<int, List<String>> get appointment => {
        0: [
          "surgery",
          "2024-01-10",
          "imadskalo",
          "images/surgery.png",
          "images/badr.jpg"
        ],
        1: [
          "surgery",
          "2024-02-10",
          "imadskalo",
          "images/surgery.png",
          "images/badr.jpg"
        ],
        2: [
          "surgery",
          "2024-03-10",
          "imadskalo",
          "images/surgery.png",
          "images/badr.jpg"
        ],
        3: [
          "surgery",
          "2024-04-10",
          "imadskalo",
          "images/surgery.png",
          "images/badr.jpg"
        ],
        4: [
          "surgery",
          "2024-05-10",
          "imadskalo",
          "images/surgery.png",
          "images/badr.jpg"
        ],
        5: [
          "surgery",
          "2024-06-10",
          "imadskalo",
          "images/surgery.png",
          "images/badr.jpg"
        ],
        6: [
          "surgery",
          "2024-07-10",
          "imadskalo",
          "images/surgery.png",
          "images/badr.jpg"
        ],
        7: [
          "surgery",
          "2024-08-10",
          "imadskalo",
          "images/surgery.png",
          "images/badr.jpg"
        ],
        8: [
          "surgery",
          "2024-09-10",
          "imadskalo",
          "images/surgery.png",
          "images/badr.jpg"
        ]
      };

  bool checkifempty() {
    if (appointment.isEmpty) return false;
    return true;
  }
}
