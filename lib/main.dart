// // import 'package:flutter/material.dart';
// // import 'package:peace_radio/core/extension/screen_utils.dart';
// // import 'package:peace_radio/core/theme/app_theme.dart';

// // import 'package:peace_radio/feature/dashboard/view/dashboard_screen.dart';
// // import 'init.dart';

// // void main() async {
// //   WidgetsFlutterBinding.ensureInitialized();
// //   await init();
// //   runApp(const MyApp());
// // }

// // class MyApp extends StatelessWidget {
// //   const MyApp({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     ScreenUtils.init(context);
// //     return MaterialApp(
// //       debugShowCheckedModeBanner: false,
// //       theme: AppTheme.appTheme,
// //       home: DashboardScreen(),
// //     );
// //   }
// // }



// // // import 'package:flutter/material.dart';
// // // import 'package:flutter_riverpod/flutter_riverpod.dart';
// // // import 'package:get/get.dart';
// // // import 'package:peace_radio/core/theme/app_theme.dart';
// // // import 'package:peace_radio/feature/course/core/routes/app_routes.dart';
// // // import 'package:peace_radio/feature/dashboard/view/dashboard_screen.dart';

// // // class MyApp extends StatelessWidget {
// // //   const MyApp({super.key});

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return ProviderScope(
// // //       child: GetMaterialApp(
// // //         debugShowCheckedModeBanner: false,
// // //         theme: AppTheme.appTheme,
// // //         home: DashboardScreen(),
// // //         getPages: AppRoutes.appPages, // learning app routes also available
// // //       ),
// // //     );
// // //   }
// // // }



// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:get/get.dart';  // ✅ Add this import
// import 'package:peace_radio/core/extension/screen_utils.dart';
// import 'package:peace_radio/core/theme/app_theme.dart';
// import 'package:peace_radio/feature/dashboard/view/dashboard_screen.dart';
// import 'init.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await init();
//   runApp(const ProviderScope(child: MyApp()));
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     ScreenUtils.init(context);
//     return GetMaterialApp(  // ✅ Changed from MaterialApp to GetMaterialApp
//       debugShowCheckedModeBanner: false,
//       theme: AppTheme.appTheme,
//       home: const DashboardScreen(),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:peace_radio/core/extension/screen_utils.dart';
import 'package:peace_radio/core/theme/app_theme.dart';
import 'package:peace_radio/feature/dashboard/view/dashboard_screen.dart';
import 'package:peace_radio/feature/course/core/routes/app_routes.dart' as course_routes;  // ✅ Import course routes
import 'init.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await init();
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    ScreenUtils.init(context);
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.appTheme,
      home: const DashboardScreen(),
      getPages: course_routes.AppRoutes.appPages,  // ✅ Add course routes
      unknownRoute: course_routes.AppRoutes.appPages.last,  // ✅ Add unknown route handler
    );
  }
}