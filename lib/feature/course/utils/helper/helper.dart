import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/core/widget/my_button.dart';

class Helper {
  static void showSheet({
    required String message,
    IconData? icon,
    bool success = false,
    bool failure = false,
    bool showButton = false,
    VoidCallback? onBack,
    Color? color,
  }) {
    Get.bottomSheet(
      SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(width: double.maxFinite),
              Container(
                margin: const EdgeInsets.only(bottom: 15),
                height: 4,
                width: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.grey.shade300,
                ),
              ),

              if(failure)...[
                const Icon(Icons.error_outline, size: 40,color: Colors.red,),
                const SizedBox(height: 15),
              ],

              if(success)...[
                const Icon(Icons.check_circle_outline, size: 40,color: Colors.green,),
                const SizedBox(height: 15),
              ],

              if (icon != null) ...[
                Icon(icon, size: 40,color: color,),
                const SizedBox(height: 15),
              ],

              Text(message, style: const TextStyle(fontSize: 18),textAlign: TextAlign.center,),

              if(showButton)...[
                const SizedBox(height: 15),
                MyButton(onTap: onBack, label: 'Back',width: 200,)
              ]
            ],
          ),
        ),
      ),
      backgroundColor: Colors.white,
      isScrollControlled: true,
      isDismissible: !showButton
    );
  }

  static bool isDateAfter(DateTime? date) {
    if (date == null) return false;
    final now = DateTime.now();
    return now.isBefore(date);
  }

  static void snackBar({
    required BuildContext context,
    required String message,
  }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  static void alertBox({
    required BuildContext context,
    required String title,
    required String message,
    required VoidCallback onConfirm,
    Color color = AppColors.primary,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: Text(title, style: TextStyle(color: color)),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: onConfirm,
              child: Text('Confirm', style: TextStyle(color: color)),
            ),
          ],
        );
      },
    );
  }

  static void warningBox({
    required BuildContext context,
    required String title,
    required String message,
    bool isError = false,
  }) {
    showModalBottomSheet(
      backgroundColor: Colors.white,
      context: context,
      builder: (context) {
        return SafeArea(
          child: Container(
            width: double.maxFinite,
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 12,
              children: [
                Container(
                  height: 4,
                  width: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: Colors.grey.shade200,
                  ),
                ),

                isError
                    ? const Icon(
                  Icons.error_outline,
                  color: Colors.red,
                  size: 45,
                )
                    : const Icon(
                  Icons.check_circle_outline,
                  color: Colors.green,
                  size: 45,
                ),

                Text(
                  title,
                  style: TextStyle(
                    color: isError ? Colors.red : Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  message,
                  style: TextStyle(
                    color: isError ? Colors.red : Colors.black,
                    fontSize: 14,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static void bottomSheet({
    required BuildContext context,
    required Widget child,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      builder: (context) {
        return SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              16,
              12,
              16,
              MediaQuery.of(context).viewInsets.bottom + 16,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 4,
                  width: 48,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(2),
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 12),
                child,
              ],
            ),
          ),
        );
      },
    );
  }

  static void scrollableBottomSheet({
    required BuildContext context,
    required Widget child,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          builder: (context, scrollController) {
            return SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  16,
                  12,
                  16,
                  MediaQuery.of(context).viewInsets.bottom + 16,
                ),
                controller: scrollController,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      height: 4,
                      width: 48,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(2),
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 12),
                    child,
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
