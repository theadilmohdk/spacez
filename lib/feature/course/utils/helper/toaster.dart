// import 'package:flutter/material.dart';
// import 'package:peace_radio/feature/course/utils/constant/default.dart';
//
// class Toast {
//   static final overlayKey = GlobalKey<OverlayState>();
//
//   static void showDialogue({
//     required String message,
//     Widget? icon,
//     Color backgroundColor = Colors.black,
//     Color textColor = Colors.white,
//   }) {
//     final overlayState = overlayKey.currentState;
//
//     if (overlayState == null) {
//       debugPrint('Overlay is not attached. Toast cannot be displayed.');
//       return;
//     }
//
//     final overlayEntry = OverlayEntry(
//       builder: (context) {
//         return Positioned(
//           bottom: MediaQuery.sizeOf(context).height * 0.4,
//           left: MediaQuery.sizeOf(context).width * 0.15,
//           right: MediaQuery.sizeOf(context).width * 0.15,
//           child: Material(
//             color: Colors.transparent,
//             child: Container(
//               padding: const EdgeInsets.all(8),
//               // alignment: Alignment.center,
//               decoration: BoxDecoration(
//                 color: backgroundColor,
//                 borderRadius: Default.borderRadius12,
//               ),
//               child: Column(
//                 children: [
//                   if (icon != null) icon,
//                   const SizedBox(height: 5),
//                   Text(
//                     message,
//                     textAlign: TextAlign.center,
//                     style: TextStyle(fontSize: 15, color: textColor),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//
//     overlayState.insert(overlayEntry);
//
//     Future.delayed(const Duration(seconds: 3), () {
//       overlayEntry.remove();
//     });
//   }
//
//   static void show({
//     required String message,
//     Color backgroundColor = Colors.black,
//     Color textColor = Colors.white,
//   }) {
//     final overlayState = overlayKey.currentState;
//
//     if (overlayState == null) {
//       debugPrint('Overlay is not attached. Toast cannot be displayed.');
//       return;
//     }
//
//     final overlayEntry = OverlayEntry(
//       builder: (context) {
//         return Positioned(
//           bottom: MediaQuery.sizeOf(context).height * 0.1,
//           left: MediaQuery.sizeOf(context).width * 0.05,
//           right: MediaQuery.sizeOf(context).width * 0.05,
//           child: Material(
//             color: Colors.transparent,
//             child: Container(
//               padding: const EdgeInsets.symmetric(
//                 horizontal: 15.0,
//                 vertical: 10.0,
//               ),
//               // alignment: Alignment.center,
//               decoration: BoxDecoration(
//                 color: backgroundColor,
//                 borderRadius: Default.borderRadius5,
//               ),
//               child: Text(
//                 message,
//                 style: TextStyle(fontSize: 14, color: textColor),
//                 // textAlign: TextAlign.center,
//               ),
//             ),
//           ),
//         );
//       },
//     );
//
//     overlayState.insert(overlayEntry);
//
//     Future.delayed(const Duration(seconds: 3), () {
//       overlayEntry.remove();
//     });
//   }
// }
