// import 'package:flutter/material.dart';
// import 'package:peace_radio/common/const/app_assets.dart';
// import 'package:peace_radio/common/style/marquee_text.dart';
// import 'package:peace_radio/core/extension/context.dart';
// import 'package:peace_radio/core/extension/size.dart';
// import 'package:peace_radio/core/theme/app_colors.dart';
// import 'package:peace_radio/feature/feedback/view/app_feedback.dart';
// import 'package:peace_radio/feature/notification/view/notification_screen.dart';
// import 'package:peace_radio/feature/quiz/view/quiz_screen.dart';

// ValueNotifier<String> audioQuality = ValueNotifier('Very Low');

// class LiveHome extends StatelessWidget {
//   const LiveHome({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Container(
//           width: context.width * 0.6,
//           margin: const EdgeInsets.symmetric(vertical: 15),
//           padding: EdgeInsets.symmetric(vertical: 10.h),
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(5),
//             color: AppColors.primary,
//           ),
//           child: Container(
//             height: context.height * 0.1,
//             color: AppColors.accent,
//             alignment: Alignment.topCenter,
//             padding: const EdgeInsets.all(10),
//             child: const Text(
//               'Peace Radio - Tune to Reality',
//               style: TextStyle(color: Colors.white),
//             ),
//           ),
//         ),
//         const MarqueeText(
//           text: 'Peace Radio...  tune to reality...',
//           style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//         ),

//         const SizedBox(height: 20),

//         Image.asset(AppAssets.logo),

//         const Spacer(),

//         Container(
//           color: AppColors.primary,
//           padding: const EdgeInsets.all(12),
//           margin: const EdgeInsets.only(bottom: 12),
//           child: Row(
//             children: [
//               Container(
//                 margin: const EdgeInsets.only(right: 16),
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 12,
//                   vertical: 5,
//                 ),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(30),
//                 ),
//                 child: const Icon(Icons.play_arrow, size: 30),
//               ),
//               Text(
//                 'PLAY',
//                 style: context.textTheme.titleMedium?.copyWith(
//                   color: Colors.white,
//                 ),
//               ),
//               const Spacer(),
//               Text(
//                 '₹ DONATE',
//                 style: context.textTheme.titleMedium?.copyWith(
//                   color: Colors.white,
//                 ),
//               ),
//             ],
//           ),
//         ),

//         const Align(
//           alignment: Alignment(-0.9, 0),
//           child: Text('Audio Quality'),
//         ),

//         ValueListenableBuilder(
//           valueListenable: audioQuality,
//           builder: (_, value, _) {
//             return RadioGroup<String>(
//               groupValue: value,
//               onChanged: (value) {
//                 audioQuality.value = value!;
//               },
//               child: const Row(
//                 children: [
//                   Radio(value: 'Very Low'),
//                   Text('Very Low'),
//                   Radio(value: 'Low'),
//                   Text('Low'),
//                   Radio(value: 'Medium'),
//                   Text('Medium'),
//                   Radio(value: 'High'),
//                   Text('High'),
//                 ],
//               ),
//             );
//           },
//         ),

//         SizedBox(
//           height: context.height * 0.15,
//           child: BottomNavigationBar(
//             onTap: (value) {
//               if (value == 2) {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => const AppFeedbackScreen(),
//                   ),
//                 );
//                 return;
//               }
//               if (value == 3) {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => const NotificationScreen(),
//                   ),
//                 );
//                 return;
//               }
//               if (value == 4) {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => const QuizScreen(),
//                   ),
//                 );
//                 return;
//               }
//             },
//             type: BottomNavigationBarType.fixed,
//             selectedItemColor: AppColors.primary,
//             unselectedItemColor: AppColors.primary,
//             selectedFontSize: 12,
//             unselectedFontSize: 11,
//             unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500),
//             selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500),
//             backgroundColor: Colors.white,
//             iconSize: 30,
//             items: [
//               const BottomNavigationBarItem(
//                 icon: Icon(Icons.settings_input_antenna),
//                 label: 'Station',
//               ),
//               const BottomNavigationBarItem(
//                 icon: Icon(Icons.school),
//                 label: 'Courses',
//               ),
//               const BottomNavigationBarItem(
//                 icon: Icon(Icons.chat),
//                 label: 'Feedback',
//               ),
//               const BottomNavigationBarItem(
//                 icon: Icon(Icons.notifications_active),
//                 label: 'Notification',
//               ),
//               const BottomNavigationBarItem(
//                 icon: Icon(Icons.quiz_outlined),
//                 label: 'Quiz',
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:peace_radio/common/const/app_assets.dart';
import 'package:peace_radio/common/style/marquee_text.dart';
import 'package:peace_radio/core/extension/context.dart';
import 'package:peace_radio/core/extension/size.dart';
import 'package:peace_radio/core/theme/app_colors.dart';
import 'package:peace_radio/feature/course/features/dashboard/view/dashboard_screen.dart';
import 'package:peace_radio/feature/feedback/view/app_feedback.dart';
import 'package:peace_radio/feature/notification/view/notification_screen.dart';
import 'package:peace_radio/feature/quiz/view/quiz_screen.dart';

// ✅ Import your Course App Dashboard/Home Screen
// Change this path if needed
// import 'package:peace_radio_learning/feature/dashboard/view/dashboard_screen.dart';

ValueNotifier<String> audioQuality = ValueNotifier('Very Low');

class LiveHome extends StatelessWidget {
  const LiveHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: context.width * 0.6,
          margin: const EdgeInsets.symmetric(vertical: 15),
          padding: EdgeInsets.symmetric(vertical: 10.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            color: AppColors.primary,
          ),
          child: Container(
            height: context.height * 0.1,
            color: AppColors.accent,
            alignment: Alignment.topCenter,
            padding: const EdgeInsets.all(10),
            child: const Text(
              'Peace Radio - Tune to Reality',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
        const MarqueeText(
          text: 'Peace Radio...  tune to reality...',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 20),

        Image.asset(AppAssets.logo),

        const Spacer(),

        Container(
          color: AppColors.primary,
          padding: const EdgeInsets.all(12),
          margin: const EdgeInsets.only(bottom: 12),
          child: Row(
            children: [
              Container(
                margin: const EdgeInsets.only(right: 16),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Icon(Icons.play_arrow, size: 30),
              ),
              Text(
                'PLAY',
                style: context.textTheme.titleMedium?.copyWith(
                  color: Colors.white,
                ),
              ),
              const Spacer(),
              Text(
                '₹ DONATE',
                style: context.textTheme.titleMedium?.copyWith(
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),

        const Align(
          alignment: Alignment(-0.9, 0),
          child: Text('Audio Quality'),
        ),

        ValueListenableBuilder(
          valueListenable: audioQuality,
          builder: (_, value, _) {
            return RadioGroup<String>(
              groupValue: value,
              onChanged: (value) {
                audioQuality.value = value!;
              },
              child: const Row(
                children: [
                  Radio(value: 'Very Low'),
                  Text('Very Low'),
                  Radio(value: 'Low'),
                  Text('Low'),
                  Radio(value: 'Medium'),
                  Text('Medium'),
                  Radio(value: 'High'),
                  Text('High'),
                ],
              ),
            );
          },
        ),

        SizedBox(
          height: context.height * 0.15,
          child: BottomNavigationBar(
            onTap: (value) {
              // ✅ Courses Click (Index 1)
              if (value == 1) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DashboardScreen(),
                  ),
                );
                return;
              }

              // ✅ Feedback Click (Index 2)
              if (value == 2) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AppFeedbackScreen(),
                  ),
                );
                return;
              }

              // ✅ Notification Click (Index 3)
              if (value == 3) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const NotificationScreen(),
                  ),
                );
                return;
              }

              // ✅ Quiz Click (Index 4)
              if (value == 4) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const QuizScreen(),
                  ),
                );
                return;
              }
            },
            type: BottomNavigationBarType.fixed,
            selectedItemColor: AppColors.primary,
            unselectedItemColor: AppColors.primary,
            selectedFontSize: 12,
            unselectedFontSize: 11,
            unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500),
            selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500),
            backgroundColor: Colors.white,
            iconSize: 30,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.settings_input_antenna),
                label: 'Station',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.school),
                label: 'Courses',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.chat),
                label: 'Feedback',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.notifications_active),
                label: 'Notification',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.quiz_outlined),
                label: 'Quiz',
              ),
            ],
          ),
        ),
      ],
    );
  }
}
