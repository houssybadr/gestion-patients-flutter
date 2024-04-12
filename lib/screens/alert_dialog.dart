import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomAlertDialog {
  static void show(
      {required BuildContext context,
      required String message,
      required AlertType type,
      required VoidCallback onTap}) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return Center(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.height * 0.05,
            ),
            child: Container(
              padding: const EdgeInsets.all(10),
              height: 170,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                      child: (type == AlertType.warning)
                          ? const Icon(
                              Icons.warning_rounded,
                              color: Colors.red,
                              size: 50,
                            )
                          : const Icon(
                              Icons.check_circle,
                              color: Colors.green,
                              size: 50,
                            )),
                  const SizedBox(height: 15),
                  Center(
                    child: Text(
                      message,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onPrimary,
                        fontSize: 14,
                        decoration: TextDecoration.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Flexible(
                    child: ElevatedButton(
                      onPressed: onTap,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: (type == AlertType.warning)
                            ? Colors.red.shade200
                            : Colors.green.shade200,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        "45".tr,
                        style: const TextStyle(fontSize: 14),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

enum AlertType { comfirmation, warning }
