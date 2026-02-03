import 'package:flutter/material.dart';

class Default {
  static BorderRadius borderRadius5 = BorderRadius.circular(5);
  static BorderRadius borderRadius8 = BorderRadius.circular(8);
  static BorderRadius borderRadius12 = BorderRadius.circular(12);
  static BorderRadius borderRadius16 = BorderRadius.circular(15);

  static void defaultBottomSheet({
    required BuildContext context,
    double initial = 0.4,
    required Widget child,
  }) {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (context) {
        return DraggableScrollableSheet(
          maxChildSize: 0.9,
          initialChildSize: initial,
          expand: false,
          builder: (context, scrollController) {
            return SafeArea(
              child: Container(
                padding: const EdgeInsets.all(18.0),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(25),
                  ),
                ),
                child: SingleChildScrollView(
                  controller: scrollController,
                  child: child,
                ),
              ),
            );
          },
        );
      },
    );
  }
}
