import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DarkLightModeController extends GetxController {
  

  Mode _mode=Mode.dark;
  


  void modeToggle(){
    switch (_mode) {
      case Mode.dark:
        _mode=Mode.light;
        Get.changeThemeMode(ThemeMode.light);
        break;
      default:
      Get.changeThemeMode(ThemeMode.dark);
      _mode=Mode.dark;
    
    }

  }
  Icon get iconToggle=>_mode == Mode.dark?  const Icon(Icons.light_mode_rounded): const Icon(Icons.dark_mode);
  

}
enum Mode{dark,light}
