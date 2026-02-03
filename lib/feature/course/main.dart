// // import 'package:flutter/material.dart';
// // import 'package:flutter_riverpod/flutter_riverpod.dart';
// // import 'package:get/get.dart';
// // import 'package:peace_radio_learning/core/routes/app_routes.dart';
// // import 'package:peace_radio_learning/core/theme/app_theme.dart';
// // import 'package:flutter_localizations/flutter_localizations.dart';

// // // @pragma('vm:entry-point')
// // // void notificationTapBackground(NotificationResponse notificationResponse) {
// // //   // handle action
// // //   debugPrint(notificationResponse.data.toString());
// // //   final json = jsonDecode(notificationResponse.payload ?? '');
// // //   Get.toNamed(CourseScreen.route ,arguments: json['module_id']);
// // // }

// // void main() async {
// //   WidgetsFlutterBinding.ensureInitialized();
// //   _intiBackgroundPlay();
// //   // await NotificationService.init();
// //   runApp(const ProviderScope(child: MyApp()));
// // }


// // void _intiBackgroundPlay() async {
// //   // try {
// //   //   await JustAudioBackground.init(
// //   //     androidNotificationChannelId: 'com.ryanheise.bg_demo.channel.audio',
// //   //     androidNotificationChannelName: 'Audio playback',
// //   //     androidNotificationOngoing: true,
// //   //   );
// //   // } catch (e) {
// //   //   debugPrint('$e');
// //   // }
// // }

// // class MyApp extends StatelessWidget {

// //   const MyApp({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return GetMaterialApp(
// //       locale: const Locale('en', 'GB'),
// //       supportedLocales: const [Locale('en', 'US'), Locale('en', 'GB')],
// //       title: 'PEACE RADIO LEARNING APP',
// //       localizationsDelegates: GlobalMaterialLocalizations.delegates,
// //       theme: AppTheme.appTheme,
// //       debugShowCheckedModeBanner: false,
// //       initialRoute: '/',
// //       getPages: AppRoutes.appPages,
// //       unknownRoute: AppRoutes.appPages.last,
// //       builder: (context, child) {
// //         return MediaQuery(
// //           data: MediaQuery.of(context).copyWith(
// //             textScaler: TextScaler.linear(fontSizeOption.scale)
// //           ),
// //           child: child!,
// //         );
// //       },
// //     );
// //   }
// // }


// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:get/get.dart';
// import 'package:peace_radio_learning/core/routes/app_routes.dart';
// import 'package:peace_radio_learning/core/theme/app_theme.dart';
// import 'package:flutter_localizations/flutter_localizations.dart';
// import 'package:peace_radio_learning/features/profile/viewmodel/font_size_provider.dart';

// // @pragma('vm:entry-point')
// // void notificationTapBackground(NotificationResponse notificationResponse) {
// //   // handle action
// //   debugPrint(notificationResponse.data.toString());
// //   final json = jsonDecode(notificationResponse.payload ?? '');
// //   Get.toNamed(CourseScreen.route ,arguments: json['module_id']);
// // }

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   _intiBackgroundPlay();
//   // await NotificationService.init();
//   runApp(const ProviderScope(child: MyApp()));
// }


// void _intiBackgroundPlay() async {
//   // try {
//   //   await JustAudioBackground.init(
//   //     androidNotificationChannelId: 'com.ryanheise.bg_demo.channel.audio',
//   //     androidNotificationChannelName: 'Audio playback',
//   //     androidNotificationOngoing: true,
//   //   );
//   // } catch (e) {
//   //   debugPrint('$e');
//   // }
// }

// class MyApp extends ConsumerWidget {  // Changed from StatelessWidget to ConsumerWidget

//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {  // Added WidgetRef ref parameter
//     final fontSizeOption = ref.watch(fontSizeProvider);  // Watch the provider

//     return GetMaterialApp(
//       locale: const Locale('en', 'GB'),
//       supportedLocales: const [Locale('en', 'US'), Locale('en', 'GB')],
//       title: 'PEACE RADIO LEARNING APP',
//       localizationsDelegates: GlobalMaterialLocalizations.delegates,
//       theme: AppTheme.appTheme,
//       debugShowCheckedModeBanner: false,
//       initialRoute: '/',
//       getPages: AppRoutes.appPages,
//       unknownRoute: AppRoutes.appPages.last,
//       builder: (context, child) {
//         return MediaQuery(
//           data: MediaQuery.of(context).copyWith(
//             textScaler: TextScaler.linear(fontSizeOption.scale)
//           ),
//           child: child!,
//         );
//       },
//     );
//   }
// }