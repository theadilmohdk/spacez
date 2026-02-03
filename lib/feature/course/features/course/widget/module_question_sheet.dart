// // import 'package:flutter/cupertino.dart';
// // import 'package:flutter/material.dart';
// // import 'package:flutter_riverpod/flutter_riverpod.dart';
// // import 'package:peace_radio/feature/course/core/provider/audi_play_provider.dart';
// // import 'package:peace_radio/feature/course/core/provider/audio_state.dart';
// // import 'package:peace_radio/feature/course/core/theme/app_color.dart';
// // import 'package:peace_radio/feature/course/core/widget/error_widget.dart';
// // import 'package:peace_radio/feature/course/core/widget/loader.dart';
// // import 'package:peace_radio/feature/course/core/widget/my_button.dart';import 'package:peace_radio/feature/course/features/course/model/questions.dart';
// // import 'package:peace_radio/feature/course/features/course/view/exam_sucess_screen.dart';
// // import 'package:peace_radio/feature/course/features/course/viewmodel/course_provider.dart';
// // import 'package:peace_radio/feature/course/features/home/viewmodel/home_provider.dart';
// // import 'package:peace_radio/feature/course/utils/constant/app_strings.dart';
// // import 'package:peace_radio/feature/course/utils/helper/date_formater.dart';
// // import 'package:peace_radio/feature/course/utils/helper/helper.dart';

// // import '../repository/course_repository.dart';

// // class ModuleQuestionSheetWidget extends ConsumerStatefulWidget {
// //   final int moduleId;
// //   final int courseId;
// //   final String title;
// //   final String type;
// //   final String courseName;
// //   final String? reference;
// //   final bool isFeature;
// //   final bool isLive;
// //   final int classNo;
// //   final DateTime endDate;

// //   const ModuleQuestionSheetWidget({
// //     super.key,
// //     required this.moduleId,
// //     required this.courseId,
// //     required this.title,
// //     required this.type,
// //     required this.courseName,
// //     this.reference,
// //     required this.isFeature,
// //     required this.isLive,
// //     required this.classNo,
// //     required this.endDate,
// //   });

// //   @override
// //   ConsumerState<ModuleQuestionSheetWidget> createState() =>
// //       _ModuleQuestionSheetWidgetState();
// // }

// // class _ModuleQuestionSheetWidgetState
// //     extends ConsumerState<ModuleQuestionSheetWidget> {
// //   Map<String?, String?> selectedOptions = {};
// //   Map<String?, String?> answeredOptions = {};

// //   @override
// //   void initState() {
// //     selectedOptions.clear();
// //     answeredOptions.clear();
// //     super.initState();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final questions = ref.watch(moduleQuestionProvider(widget.moduleId));
// //     final audioController = ref.read(audioPlayerProvider.notifier);
// //     return questions.when(
// //       data: (value) {
// //         final data = List<CourseQuestionModel>.from(
// //           value['questions'].map((e) => CourseQuestionModel.fromJson(e)),
// //         );
// //         if(data.isEmpty){
// //           return const Center(
// //             child: Text(
// //               'No Question Available at this moment',
// //               style: TextStyle(fontSize: 16, color: Colors.grey),
// //             ),
// //           );
// //         }
// //         return Column(
// //           children: [
// //             if (widget.type == 'Final')
// //               Text(
// //                 widget.courseName,
// //                 style: TextTheme.of(context).titleMedium,
// //               ),
// //             if (widget.type != 'Review' &&
// //                 !widget.isFeature &&
// //                 widget.type != 'Final')
// //               Text(
// //                 'Class ${widget.classNo}',
// //                 style: TextTheme.of(context).titleMedium,
// //               ),
// //             if (!widget.isFeature && widget.type != 'Class')
// //               Text(
// //                 "${widget.type} ${widget.title}",
// //                 style: const TextStyle(
// //                   fontSize: 17,
// //                   fontWeight: FontWeight.bold,
// //                 ),
// //                 overflow: TextOverflow.ellipsis,
// //                 textAlign: TextAlign.center,
// //               ),
// //             if(widget.type == 'Class' && !widget.isFeature)
// //               Text(
// //                 widget.title,
// //                 style: TextTheme.of(context).titleMedium,
// //                 textAlign: TextAlign.center,
// //               ),
// //             ...List.generate(data.length, (index) {
// //               final question = data[index];
// //               final answer = question.answer;
// //               return Card(
// //                 child: Padding(
// //                   padding: const EdgeInsets.all(10.0),
// //                   child: Column(
// //                     children: [
// //                       Row(
// //                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                         children: [
// //                           Container(
// //                             height: 35,
// //                             width: 35,
// //                             alignment: Alignment.center,
// //                             decoration: BoxDecoration(
// //                               color: AppColors.secondary,
// //                               borderRadius: BorderRadius.circular(12),
// //                               gradient: LinearGradient(
// //                                 colors: [
// //                                   AppColors.primary,
// //                                   AppColors.primary.withValues(alpha: 0.7),
// //                                 ],
// //                               ),
// //                               boxShadow: [
// //                                 BoxShadow(
// //                                   color: AppColors.primary.withValues(
// //                                     alpha: 0.3,
// //                                   ),
// //                                   blurRadius: 8,
// //                                   offset: const Offset(0, 2),
// //                                 ),
// //                               ],
// //                             ),
// //                             child: Text(
// //                               '${index + 1}',
// //                               style: const TextStyle(
// //                                 color: AppColors.onPrimary,
// //                                 fontWeight: FontWeight.bold,
// //                                 fontSize: 16,
// //                               ),
// //                             ),
// //                           ),
// //                           if (question.questionAudioUrl != null &&
// //                               question.questionAudioUrl != false)
// //                             Consumer(builder: (context, ref, child) {
// //                               final audioState = ref.watch(audioPlayerProvider);
// //                               return Container(
// //                                 decoration: BoxDecoration(
// //                                   color: AppColors.primary.withValues(
// //                                     alpha: 0.1,
// //                                   ),
// //                                   borderRadius: BorderRadius.circular(25),
// //                                 ),
// //                                 child: IconButton(
// //                                   onPressed: () {
// //                                     if (audioState.state ==
// //                                         AudioPlayerState.playing &&
// //                                         audioState.currentUrl ==
// //                                             question.questionAudioUrl) {
// //                                       audioController.pause();
// //                                     } else if (audioState.state ==
// //                                         AudioPlayerState.paused &&
// //                                         audioState.currentUrl ==
// //                                             question.questionAudio) {
// //                                       audioController.resume();
// //                                     } else {
// //                                       audioController.playAudio(
// //                                         question.questionAudioUrl,
// //                                         question.question ??
// //                                             'Question ${index + 1}',
// //                                       );
// //                                     }
// //                                   },
// //                                   icon: Icon(
// //                                     audioState.state == AudioPlayerState.playing && audioState.currentUrl == question.questionAudioUrl
// //                                         ? CupertinoIcons.pause_circle
// //                                         : CupertinoIcons.play_circle,
// //                                     color: AppColors.primary,
// //                                     size: 28,
// //                                   ),
// //                                 ),
// //                               );
// //                             },)
// //                         ],
// //                       ),
// //                       Consumer(
// //                         builder: (context, ref, child) {
// //                           final audioState = ref.watch(audioPlayerProvider);
// //                           if(audioState.currentUrl == question.questionAudioUrl && audioState.state == AudioPlayerState.playing) {
// //                             return Slider(
// //                               min: 0.0,
// //                               max: audioState.duration.inMilliseconds.toDouble(),
// //                               value: audioState.position.inMilliseconds.toDouble(),
// //                               onChanged: (value) {
// //                                 audioController.seekTo(Duration(milliseconds: value.toInt()));
// //                               },
// //                             );
// //                           }
// //                           return const SizedBox.shrink();
// //                         },
// //                       ),
// //                       const SizedBox(height: 5),
// //                       Container(
// //                         width: double.infinity,
// //                         padding: const EdgeInsets.all(16),
// //                         decoration: BoxDecoration(
// //                           color: Colors.grey[50],
// //                           borderRadius: BorderRadius.circular(12),
// //                           border: Border.all(color: Colors.grey[200]!),
// //                         ),
// //                         child: Text(
// //                           '${question.question}',
// //                           style: const TextStyle(fontSize: 18),
// //                         ),
// //                       ),
// //                       const SizedBox(height: 10),
// //                       ...List.generate(question.options.length, (opt) {
// //                         final option = question.options[opt];
// //                         final optionId = option.optionId.toString();

// //                         // if (option.isAnswer == 1) {
// //                         //   showAnsweredOptions(
// //                         //     question.id.toString(),
// //                         //     optionId,
// //                         //   );
// //                         // }
// //                         if (answer != null || answer != "0") {
// //                           showAnsweredOptions(
// //                             question.id.toString(),
// //                             answer ?? '',
// //                           );
// //                         }

// //                         return Padding(
// //                           padding: const EdgeInsets.only(bottom: 3.0),
// //                           child: RadioListTile(
// //                             tileColor: getRadioTileColor(
// //                               option: option,
// //                               answer: answer,
// //                               correct: question.correct,
// //                             ),
// //                             shape: RoundedRectangleBorder(
// //                               borderRadius: BorderRadius.circular(16),
// //                               side: const BorderSide(color: Colors.black12),
// //                             ),
// //                             activeColor:
// //                             question.correct == null
// //                             // answer == "0" || answer == null
// //                                 ? AppColors.secondary
// //                                 : Colors.grey,
// //                             value: optionId,
// //                             groupValue:
// //                             selectedOptions[question.id.toString()] ??
// //                                 answeredOptions[question.id.toString()],
// //                             title: Text(
// //                               '${String.fromCharCode(97 + opt).toUpperCase()}) ${option.option}',
// //                               style: const TextStyle(fontSize: 17),
// //                             ),
// //                             onChanged: (widget.isLive && widget.endDate.isBefore(DateTime.now())) ? null: (value) {
// //                               if (!widget.isLive && answer != "0") {
// //                                 return;
// //                               } else {
// //                                 // if (selectedOptions.isEmpty && answeredOptions.isNotEmpty) {
// //                                 //   populateSelectedOptionsFromAnswered();
// //                                 // }
// //                                 setState(() {
// //                                   selectedOptions[question.id.toString()] =
// //                                       value.toString();
// //                                 });
// //                               }
// //                             },
// //                           ),
// //                         );
// //                       }),
// //                     ],
// //                   ),
// //                 ),
// //               );
// //             }),
// //             const SizedBox(height: 10),
// //             if (selectedOptions.isNotEmpty)
// //               Text(
// //                 'Questions answered: ${selectedOptions.length} out of ${data.length}',
// //                 style: const TextStyle(
// //                   fontSize: 16,
// //                   color: AppColors.primaryGrey,
// //                   fontWeight: FontWeight.w400,
// //                 ),
// //               ),
// //             const SizedBox(height: 10),
// //             if (value['report'] != false)
// //               Text(
// //                 'Total Marks Obtained: ${getTotalMarksObtained(data)}/${data.length}',
// //                 style: const TextStyle(
// //                   fontSize: 16,
// //                   fontWeight: FontWeight.w600,
// //                 ),
// //               ),
// //             if (value['end_at'] != null)
// //               Text(
// //                 "Exam submitted on ${defaultFullDateFormat(DateTime.tryParse(value['end_at']))}",
// //                 style: const TextStyle(
// //                   color: Colors.grey,
// //                   fontStyle: FontStyle.italic,
// //                   fontSize: 12,
// //                 ),
// //               ),
// //             const SizedBox(height: 10),
// //             if(widget.isLive && widget.endDate.isBefore(DateTime.now())) const Text(
// //               AppStrings.liveExamEndWarning,
// //               textAlign: TextAlign.center,
// //               style: TextStyle(
// //                   color: Colors.red,
// //                   fontSize: 15
// //               ),
// //             ),
// //             const SizedBox(height: 10),
// //             MyButton(
// //               onTap:
// //               (data.first.answer == "0" || data.first.answer == null) && !widget.isLive || (widget.isLive && widget.endDate.isAfter(DateTime.now()))
// //                   ? () async {
// //                 final List<Map<String, dynamic>> answers =
// //                 selectedOptions.entries.map((entry) {
// //                   return {
// //                     'course_question_id': entry.key,
// //                     'option_id': entry.value,
// //                   };
// //                 }).toList();
// //                 if (answers.isNotEmpty &&
// //                     answers.length == data.length) {
// //                   var result = await ref
// //                       .read(courseRepositoryProvider)
// //                       .submitClassTest(
// //                     moduleId: widget.moduleId,
// //                     courseId: widget.courseId,
// //                     type: widget.type,
// //                     answers: answers,
// //                   );
// //                   result.when(
// //                     success: (data) {
// //                       selectedOptions.clear();
// //                       answeredOptions.clear();
// //                       ref.invalidate(courseProvider);
// //                       ref.invalidate(homeProvider);
// //                       if (!widget.isFeature) Navigator.pop(context);
// //                       Navigator.push(
// //                         context,
// //                         MaterialPageRoute(
// //                           builder:
// //                               (context) => ExamSuccessScreen(
// //                             data: data,
// //                             isParentReview:
// //                             widget.type == 'Review',
// //                             isLive: widget.isLive,
// //                           ),
// //                         ),
// //                       );
// //                     },
// //                     failure: (error) {
// //                       if (!widget.isFeature) Navigator.pop(context);
// //                       Helper.showSheet(
// //                           message: error,
// //                           failure: true
// //                       );
// //                     },
// //                   );
// //                 } else {
// //                   Helper.showSheet(message: 'Please answer all questions',failure: true);
// //                 }
// //               }
// //                   : null,
// //               label: data.first.answer == "0"
// //                   ? 'Submit'
// //                   : 'Answer Already Submitted',
// //             ),
// //           ],
// //         );
// //       },
// //       error:
// //           (error, stackTrace) =>
// //               MyErrorWidget(height: 200, error: error.toString()),
// //       loading: () => const Loader(),
// //     );
// //   }

// //   Color getRadioTileColor({
// //     required Option option,
// //     required String? answer,
// //     required int? correct,
// //   }) {
// //     var optionId = option.optionId.toString();
// //     if(answer == "0" || answer == null) {
// //       return Colors.white;
// //     } else if(answer == optionId && correct == 1) {
// //       return Colors.green.shade100;
// //     } else if(answer == optionId && correct == 0) {
// //       return Colors.red.shade100;
// //     } else if(option.isAnswer == 1) {
// //       return Colors.green.shade100;
// //     } else {
// //       return Colors.grey.shade50;
// //     }
// //   }

// //   void showAnsweredOptions(String qNo, String optionId) {
// //     answeredOptions[qNo] = optionId;
// //   }

// //   int getTotalMarksObtained(List<CourseQuestionModel> questions) {
// //     int total = 0;
// //     for (var que in questions) {
// //       if (que.correct == 1) {
// //         total++;
// //       }
// //     }
// //     return total;
// //   }

// //   void populateSelectedOptionsFromAnswered() {
// //     setState(() {
// //       selectedOptions.clear();
// //       selectedOptions.addAll(answeredOptions);
// //     });
// //   }
// // }

// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:peace_radio/feature/course/core/provider/audi_play_provider.dart';
// import 'package:peace_radio/feature/course/core/provider/audio_state.dart';
// import 'package:peace_radio/feature/course/core/theme/app_color.dart';
// import 'package:peace_radio/feature/course/core/widget/error_widget.dart';
// import 'package:peace_radio/feature/course/core/widget/loader.dart';
// import 'package:peace_radio/feature/course/core/widget/my_button.dart';
// import 'package:peace_radio/feature/course/features/course/model/questions.dart';
// import 'package:peace_radio/feature/course/features/course/view/exam_sucess_screen.dart';
// import 'package:peace_radio/feature/course/features/course/viewmodel/course_provider.dart';
// import 'package:peace_radio/feature/course/features/home/viewmodel/home_provider.dart';
// import 'package:peace_radio/feature/course/utils/constant/app_strings.dart';
// import 'package:peace_radio/feature/course/utils/helper/date_formater.dart';
// import 'package:peace_radio/feature/course/utils/helper/helper.dart';

// import '../repository/course_repository.dart';

// class ModuleQuestionSheetWidget extends ConsumerStatefulWidget {
//   final int moduleId;
//   final int courseId;
//   final String title;
//   final String type;
//   final String courseName;
//   final String? reference;
//   final bool isFeature;
//   final bool isLive;
//   final int classNo;
//   final DateTime endDate;

//   const ModuleQuestionSheetWidget({
//     super.key,
//     required this.moduleId,
//     required this.courseId,
//     required this.title,
//     required this.type,
//     required this.courseName,
//     this.reference,
//     required this.isFeature,
//     required this.isLive,
//     required this.classNo,
//     required this.endDate,
//   });

//   @override
//   ConsumerState<ModuleQuestionSheetWidget> createState() =>
//       _ModuleQuestionSheetWidgetState();
// }

// class _ModuleQuestionSheetWidgetState
//     extends ConsumerState<ModuleQuestionSheetWidget> {
//   Map<String?, String?> selectedOptions = {};
//   Map<String?, String?> answeredOptions = {};

//   @override
//   void initState() {
//     selectedOptions.clear();
//     answeredOptions.clear();
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final questions = ref.watch(moduleQuestionProvider(widget.moduleId));
//     final audioController = ref.read(audioPlayerProvider.notifier);
//     return questions.when(
//       data: (value) {
//         final data = List<CourseQuestionModel>.from(
//           value['questions'].map((e) => CourseQuestionModel.fromJson(e)),
//         );
//         if (data.isEmpty) {
//           return const Center(
//             child: Text(
//               'No Question Available at this moment',
//               style: TextStyle(fontSize: 16, color: Colors.grey),
//             ),
//           );
//         }
//         return Column(
//           children: [
//             if (widget.type == 'Final')
//               Text(widget.courseName, style: TextTheme.of(context).titleMedium),
//             if (widget.type != 'Review' &&
//                 !widget.isFeature &&
//                 widget.type != 'Final')
//               Text(
//                 'Class ${widget.classNo}',
//                 style: TextTheme.of(context).titleMedium,
//               ),
//             if (!widget.isFeature && widget.type != 'Class')
//               Text(
//                 "${widget.type} ${widget.title}",
//                 style: const TextStyle(
//                   fontSize: 17,
//                   fontWeight: FontWeight.bold,
//                 ),
//                 overflow: TextOverflow.ellipsis,
//                 textAlign: TextAlign.center,
//               ),
//             if (widget.type == 'Class' && !widget.isFeature)
//               Text(
//                 widget.title,
//                 style: TextTheme.of(context).titleMedium,
//                 textAlign: TextAlign.center,
//               ),
//             ...List.generate(data.length, (index) {
//               final question = data[index];
//               final answer = question.answer;
//               return Card(
//                 elevation: 2,
//                 margin: const EdgeInsets.only(bottom: 16),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.all(10.0),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Container(
//                             height: 35,
//                             width: 35,
//                             alignment: Alignment.center,
//                             decoration: BoxDecoration(
//                               color: AppColors.secondary,
//                               borderRadius: BorderRadius.circular(12),
//                               gradient: LinearGradient(
//                                 colors: [
//                                   AppColors.primary,
//                                   AppColors.primary.withValues(alpha: 0.7),
//                                 ],
//                               ),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: AppColors.primary.withValues(
//                                     alpha: 0.3,
//                                   ),
//                                   blurRadius: 8,
//                                   offset: const Offset(0, 2),
//                                 ),
//                               ],
//                             ),
//                             child: Text(
//                               '${index + 1}',
//                               style: const TextStyle(
//                                 color: AppColors.onPrimary,
//                                 fontWeight: FontWeight.bold,
//                                 fontSize: 16,
//                               ),
//                             ),
//                           ),
//                           if (question.questionAudioUrl != null &&
//                               question.questionAudioUrl != false)
//                             Consumer(
//                               builder: (context, ref, child) {
//                                 final audioState = ref.watch(
//                                   audioPlayerProvider,
//                                 );
//                                 return Container(
//                                   decoration: BoxDecoration(
//                                     color: AppColors.primary.withValues(
//                                       alpha: 0.1,
//                                     ),
//                                     borderRadius: BorderRadius.circular(25),
//                                   ),
//                                   child: IconButton(
//                                     onPressed: () {
//                                       if (audioState.state ==
//                                               AudioPlayerState.playing &&
//                                           audioState.currentUrl ==
//                                               question.questionAudioUrl) {
//                                         audioController.pause();
//                                       } else if (audioState.state ==
//                                               AudioPlayerState.paused &&
//                                           audioState.currentUrl ==
//                                               question.questionAudio) {
//                                         audioController.resume();
//                                       } else {
//                                         audioController.playAudio(
//                                           question.questionAudioUrl,
//                                           question.question ??
//                                               'Question ${index + 1}',
//                                         );
//                                       }
//                                     },
//                                     icon: Icon(
//                                       audioState.state ==
//                                                   AudioPlayerState.playing &&
//                                               audioState.currentUrl ==
//                                                   question.questionAudioUrl
//                                           ? CupertinoIcons.pause_circle
//                                           : CupertinoIcons.play_circle,
//                                       color: AppColors.primary,
//                                       size: 28,
//                                     ),
//                                   ),
//                                 );
//                               },
//                             ),
//                         ],
//                       ),
//                       Consumer(
//                         builder: (context, ref, child) {
//                           final audioState = ref.watch(audioPlayerProvider);
//                           if (audioState.currentUrl ==
//                                   question.questionAudioUrl &&
//                               audioState.state == AudioPlayerState.playing) {
//                             return Slider(
//                               min: 0.0,
//                               max:
//                                   audioState.duration.inMilliseconds.toDouble(),
//                               value:
//                                   audioState.position.inMilliseconds.toDouble(),
//                               onChanged: (value) {
//                                 audioController.seekTo(
//                                   Duration(milliseconds: value.toInt()),
//                                 );
//                               },
//                             );
//                           }
//                           return const SizedBox.shrink();
//                         },
//                       ),
//                       const SizedBox(height: 10),
//                       // Question Text Container
//                       Container(
//                         width: double.infinity,
//                         padding: const EdgeInsets.all(16),
//                         decoration: BoxDecoration(
//                           color: Colors.grey[50],
//                           borderRadius: BorderRadius.circular(12),
//                           border: Border.all(color: Colors.grey[200]!),
//                         ),
//                         child: Text(
//                           '${question.question}',
//                           style: const TextStyle(fontSize: 18),
//                         ),
//                       ),
//                       // Question Image
//                       if (question.questionImageUrl != null &&
//                           question.questionImageUrl.toString().isNotEmpty &&
//                           question.questionImageUrl != false)
//                         Padding(
//                           padding: const EdgeInsets.only(top: 12),
//                           child: GestureDetector(
//                             onTap:
//                                 () => _showImageDialog(
//                                   context,
//                                   question.questionImageUrl.toString(),
//                                 ),
//                             child: Container(
//                               width: double.infinity,
//                               constraints: const BoxConstraints(maxHeight: 300),
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(12),
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: Colors.black.withValues(alpha: 0.1),
//                                     blurRadius: 8,
//                                     offset: const Offset(0, 2),
//                                   ),
//                                 ],
//                               ),
//                               child: ClipRRect(
//                                 borderRadius: BorderRadius.circular(12),
//                                 child: Stack(
//                                   children: [
//                                     Image.network(
//                                       question.questionImageUrl.toString(),
//                                       width: double.infinity,
//                                       fit: BoxFit.cover,
//                                       loadingBuilder: (
//                                         context,
//                                         child,
//                                         loadingProgress,
//                                       ) {
//                                         if (loadingProgress == null)
//                                           return child;
//                                         return Container(
//                                           height: 200,
//                                           alignment: Alignment.center,
//                                           child: CircularProgressIndicator(
//                                             value:
//                                                 loadingProgress
//                                                             .expectedTotalBytes !=
//                                                         null
//                                                     ? loadingProgress
//                                                             .cumulativeBytesLoaded /
//                                                         loadingProgress
//                                                             .expectedTotalBytes!
//                                                     : null,
//                                           ),
//                                         );
//                                       },
//                                       errorBuilder: (
//                                         context,
//                                         error,
//                                         stackTrace,
//                                       ) {
//                                         return Container(
//                                           height: 200,
//                                           alignment: Alignment.center,
//                                           decoration: BoxDecoration(
//                                             color: Colors.grey[200],
//                                             borderRadius: BorderRadius.circular(
//                                               12,
//                                             ),
//                                           ),
//                                           child: Column(
//                                             mainAxisAlignment:
//                                                 MainAxisAlignment.center,
//                                             children: [
//                                               Icon(
//                                                 Icons.broken_image_outlined,
//                                                 size: 48,
//                                                 color: Colors.grey[400],
//                                               ),
//                                               const SizedBox(height: 8),
//                                               Text(
//                                                 'Failed to load image',
//                                                 style: TextStyle(
//                                                   color: Colors.grey[600],
//                                                   fontSize: 14,
//                                                 ),
//                                               ),
//                                             ],
//                                           ),
//                                         );
//                                       },
//                                     ),
//                                     // Expand icon overlay
//                                     Positioned(
//                                       top: 8,
//                                       right: 8,
//                                       child: Container(
//                                         padding: const EdgeInsets.all(6),
//                                         decoration: BoxDecoration(
//                                           color: Colors.black.withValues(
//                                             alpha: 0.5,
//                                           ),
//                                           borderRadius: BorderRadius.circular(
//                                             8,
//                                           ),
//                                         ),
//                                         child: const Icon(
//                                           Icons.zoom_in,
//                                           color: Colors.white,
//                                           size: 20,
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       const SizedBox(height: 10),
//                       // Options
//                       ...List.generate(question.options.length, (opt) {
//                         final option = question.options[opt];
//                         final optionId = option.optionId.toString();

//                         if (answer != null || answer != "0") {
//                           showAnsweredOptions(
//                             question.id.toString(),
//                             answer ?? '',
//                           );
//                         }

//                         return Padding(
//                           padding: const EdgeInsets.only(bottom: 3.0),
//                           child: RadioListTile(
//                             tileColor: getRadioTileColor(
//                               option: option,
//                               answer: answer,
//                               correct: question.correct,
//                             ),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(16),
//                               side: const BorderSide(color: Colors.black12),
//                             ),
//                             activeColor:
//                                 question.correct == null
//                                     ? AppColors.secondary
//                                     : Colors.grey,
//                             value: optionId,
//                             groupValue:
//                                 selectedOptions[question.id.toString()] ??
//                                 answeredOptions[question.id.toString()],
//                             title: Text(
//                               '${String.fromCharCode(97 + opt).toUpperCase()}) ${option.option}',
//                               style: const TextStyle(fontSize: 17),
//                             ),
//                             onChanged:
//                                 (widget.isLive &&
//                                         widget.endDate.isBefore(DateTime.now()))
//                                     ? null
//                                     : (value) {
//                                       if (!widget.isLive && answer != "0") {
//                                         return;
//                                       } else {
//                                         setState(() {
//                                           selectedOptions[question.id
//                                                   .toString()] =
//                                               value.toString();
//                                         });
//                                       }
//                                     },
//                           ),
//                         );
//                       }),
//                       // Add this after the options generation ends
//                       if (question.hint != null && question.hint!.isNotEmpty)
//                         Container(
//                           margin: const EdgeInsets.only(top: 8),
//                           padding: const EdgeInsets.all(12),
//                           decoration: BoxDecoration(
//                             color: Colors.blue.shade50,
//                             borderRadius: BorderRadius.circular(12),
//                             border: Border.all(
//                               color: Colors.blue.shade200,
//                               width: 1,
//                             ),
//                           ),
//                           child: Row(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Icon(
//                                 Icons.lightbulb_outline,
//                                 color: Colors.blue.shade700,
//                                 size: 20,
//                               ),
//                               const SizedBox(width: 8),
//                               Expanded(
//                                 child: Text(
//                                   'Hint: ${question.hint}',
//                                   style: TextStyle(
//                                     fontSize: 14,
//                                     color: Colors.blue.shade900,
//                                     fontStyle: FontStyle.italic,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                     ],
//                   ),
//                 ),
//               );
//             }),
//             const SizedBox(height: 10),
//             if (selectedOptions.isNotEmpty || answeredOptions.isNotEmpty)
//               Text(
//                 'Questions answered: ${({...answeredOptions, ...selectedOptions}).length} out of ${data.length}',
//                 style: const TextStyle(
//                   fontSize: 16,
//                   color: AppColors.primaryGrey,
//                   fontWeight: FontWeight.w400,
//                 ),
//               ),
//             // if (selectedOptions.isNotEmpty)
//             //   Text(
//             //     'Questions answered: ${selectedOptions.length} out of ${data.length}',
//             //     style: const TextStyle(
//             //       fontSize: 16,
//             //       color: AppColors.primaryGrey,
//             //       fontWeight: FontWeight.w400,
//             //     ),
//             //   ),
//             const SizedBox(height: 10),
//             if (value['report'] != false)
//               Text(
//                 'Total Marks Obtained: ${getTotalMarksObtained(data)}/${data.length}',
//                 style: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             if (value['end_at'] != null)
//               Text(
//                 "Exam submitted on ${defaultFullDateFormat(DateTime.tryParse(value['end_at']))}",
//                 style: const TextStyle(
//                   color: Colors.grey,
//                   fontStyle: FontStyle.italic,
//                   fontSize: 12,
//                 ),
//               ),
//             const SizedBox(height: 10),
//             if (widget.isLive && widget.endDate.isBefore(DateTime.now()))
//               const Text(
//                 AppStrings.liveExamEndWarning,
//                 textAlign: TextAlign.center,
//                 style: TextStyle(color: Colors.red, fontSize: 15),
//               ),
//             const SizedBox(height: 10),
//             MyButton(
//               onTap:
//                   (widget.isLive && widget.endDate.isBefore(DateTime.now()))
//                       ? null // Disable only if live exam ended
//                       : () async {
//                         // Merge answeredOptions and selectedOptions
//                         final Map<String?, String?> allAnswers = {
//                           ...answeredOptions,
//                           ...selectedOptions, // selectedOptions will override answeredOptions
//                         };

//                         final List<Map<String, dynamic>> answers =
//                             allAnswers.entries.map((entry) {
//                               return {
//                                 'course_question_id': entry.key,
//                                 'option_id': entry.value,
//                               };
//                             }).toList();

//                         if (answers.isNotEmpty &&
//                             answers.length == data.length) {
//                           var result = await ref
//                               .read(courseRepositoryProvider)
//                               .submitClassTest(
//                                 moduleId: widget.moduleId,
//                                 courseId: widget.courseId,
//                                 type: widget.type,
//                                 answers: answers,
//                               );
//                           result.when(
//                             success: (data) {
//                               selectedOptions.clear();
//                               answeredOptions.clear();
//                               ref.invalidate(courseProvider);
//                               ref.invalidate(homeProvider);
//                               if (!widget.isFeature) Navigator.pop(context);
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder:
//                                       (context) => ExamSuccessScreen(
//                                         data: data,
//                                         isParentReview: widget.type == 'Review',
//                                         isLive: widget.isLive,
//                                       ),
//                                 ),
//                               );
//                             },
//                             failure: (error) {
//                               if (!widget.isFeature) Navigator.pop(context);
//                               Helper.showSheet(message: error, failure: true);
//                             },
//                           );
//                         } else {
//                           Helper.showSheet(
//                             message: 'Please answer all questions',
//                             failure: true,
//                           );
//                         }
//                       },
//               label:
//                   selectedOptions.isNotEmpty
//                       ? 'Resubmit' // Show "Resubmit" when user changes answers
//                       : (data.first.answer == "0" || data.first.answer == null)
//                       ? 'Submit'
//                       : 'Answer Already Submitted',
//             ),
//             // MyButton(
//             //   onTap:
//             //       (data.first.answer == "0" || data.first.answer == null) &&
//             //                   !widget.isLive ||
//             //               (widget.isLive &&
//             //                   widget.endDate.isAfter(DateTime.now()))
//             //           ? () async {
//             //             final List<Map<String, dynamic>> answers =
//             //                 selectedOptions.entries.map((entry) {
//             //                   return {
//             //                     'course_question_id': entry.key,
//             //                     'option_id': entry.value,
//             //                   };
//             //                 }).toList();
//             //             if (answers.isNotEmpty &&
//             //                 answers.length == data.length) {
//             //               var result = await ref
//             //                   .read(courseRepositoryProvider)
//             //                   .submitClassTest(
//             //                     moduleId: widget.moduleId,
//             //                     courseId: widget.courseId,
//             //                     type: widget.type,
//             //                     answers: answers,
//             //                   );
//             //               result.when(
//             //                 success: (data) {
//             //                   selectedOptions.clear();
//             //                   answeredOptions.clear();
//             //                   ref.invalidate(courseProvider);
//             //                   ref.invalidate(homeProvider);
//             //                   if (!widget.isFeature) Navigator.pop(context);
//             //                   Navigator.push(
//             //                     context,
//             //                     MaterialPageRoute(
//             //                       builder:
//             //                           (context) => ExamSuccessScreen(
//             //                             data: data,
//             //                             isParentReview: widget.type == 'Review',
//             //                             isLive: widget.isLive,
//             //                           ),
//             //                     ),
//             //                   );
//             //                 },
//             //                 failure: (error) {
//             //                   if (!widget.isFeature) Navigator.pop(context);
//             //                   Helper.showSheet(message: error, failure: true);
//             //                 },
//             //               );
//             //             } else {
//             //               Helper.showSheet(
//             //                 message: 'Please answer all questions',
//             //                 failure: true,
//             //               );
//             //             }
//             //           }
//             //           : null,
//             //   label:
//             //       data.first.answer == "0"
//             //           ? 'Submit'
//             //           : 'Answer Already Submitted',
//             // ),
//           ],
//         );
//       },
//       error:
//           (error, stackTrace) => MyErrorWidget(
//             height: 200,
//             error: error.toString(),
//             onRetry: () {
//               ref.invalidate(moduleQuestionProvider(widget.moduleId));
//             },
//           ),
//       loading: () => const Loader(),
//     );
//   }

//   // Show image in full screen dialog
//   void _showImageDialog(BuildContext context, String imageUrl) {
//     showDialog(
//       context: context,
//       builder:
//           (context) => Dialog(
//             backgroundColor: Colors.transparent,
//             child: Stack(
//               children: [
//                 InteractiveViewer(
//                   minScale: 0.5,
//                   maxScale: 4.0,
//                   child: Container(
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(12),
//                       color: Colors.black,
//                     ),
//                     child: ClipRRect(
//                       borderRadius: BorderRadius.circular(12),
//                       child: Image.network(
//                         imageUrl,
//                         fit: BoxFit.contain,
//                         errorBuilder: (context, error, stackTrace) {
//                           return Container(
//                             height: 300,
//                             alignment: Alignment.center,
//                             child: const Column(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Icon(
//                                   Icons.broken_image_outlined,
//                                   size: 64,
//                                   color: Colors.white54,
//                                 ),
//                                 SizedBox(height: 16),
//                                 Text(
//                                   'Failed to load image',
//                                   style: TextStyle(color: Colors.white70),
//                                 ),
//                               ],
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//                   ),
//                 ),
//                 Positioned(
//                   top: 10,
//                   right: 10,
//                   child: IconButton(
//                     onPressed: () => Navigator.pop(context),
//                     icon: Container(
//                       padding: const EdgeInsets.all(8),
//                       decoration: BoxDecoration(
//                         color: Colors.black.withValues(alpha: 0.6),
//                         shape: BoxShape.circle,
//                       ),
//                       child: const Icon(
//                         Icons.close,
//                         color: Colors.white,
//                         size: 24,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//     );
//   }

//   Color getRadioTileColor({
//     required Option option,
//     required String? answer,
//     required int? correct,
//   }) {
//     var optionId = option.optionId.toString();
//     if (answer == "0" || answer == null) {
//       return Colors.white;
//     } else if (answer == optionId && correct == 1) {
//       return Colors.green.shade100;
//     } else if (answer == optionId && correct == 0) {
//       return Colors.red.shade100;
//     } else if (option.isAnswer == 1) {
//       return Colors.green.shade100;
//     } else {
//       return Colors.grey.shade50;
//     }
//   }

//   void showAnsweredOptions(String qNo, String optionId) {
//     answeredOptions[qNo] = optionId;
//   }

//   int getTotalMarksObtained(List<CourseQuestionModel> questions) {
//     int total = 0;
//     for (var que in questions) {
//       if (que.correct == 1) {
//         total++;
//       }
//     }
//     return total;
//   }

//   void populateSelectedOptionsFromAnswered() {
//     setState(() {
//       selectedOptions.clear();
//       selectedOptions.addAll(answeredOptions);
//     });
//   }
// }


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/core/provider/audi_play_provider.dart';
import 'package:peace_radio/feature/course/core/provider/audio_state.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/core/widget/error_widget.dart';
import 'package:peace_radio/feature/course/core/widget/loader.dart';
import 'package:peace_radio/feature/course/core/widget/my_button.dart';
import 'package:peace_radio/feature/course/features/course/model/questions.dart';
import 'package:peace_radio/feature/course/features/course/view/exam_sucess_screen.dart';
import 'package:peace_radio/feature/course/features/course/viewmodel/course_provider.dart';
import 'package:peace_radio/feature/course/features/home/viewmodel/home_provider.dart';
import 'package:peace_radio/feature/course/utils/constant/app_strings.dart';
import 'package:peace_radio/feature/course/utils/helper/date_formater.dart';
import 'package:peace_radio/feature/course/utils/helper/helper.dart';

import '../repository/course_repository.dart';

class ModuleQuestionSheetWidget extends ConsumerStatefulWidget {
  final int moduleId;
  final int courseId;
  final String title;
  final String type;
  final String courseName;
  final String? reference;
  final bool isFeature;
  final bool isLive;
  final int classNo;
  final DateTime endDate;

  const ModuleQuestionSheetWidget({
    super.key,
    required this.moduleId,
    required this.courseId,
    required this.title,
    required this.type,
    required this.courseName,
    this.reference,
    required this.isFeature,
    required this.isLive,
    required this.classNo,
    required this.endDate,
  });

  @override
  ConsumerState<ModuleQuestionSheetWidget> createState() =>
      _ModuleQuestionSheetWidgetState();
}

class _ModuleQuestionSheetWidgetState
    extends ConsumerState<ModuleQuestionSheetWidget> {
  Map<String?, String?> selectedOptions = {};
  Map<String?, String?> answeredOptions = {};
  bool hasSubmitted = false; // Track if user has submitted at least once

  @override
  void initState() {
    selectedOptions.clear();
    answeredOptions.clear();
    hasSubmitted = false;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final questions = ref.watch(moduleQuestionProvider(widget.moduleId));
    final audioController = ref.read(audioPlayerProvider.notifier);
    return questions.when(
      data: (value) {
        final data = List<CourseQuestionModel>.from(
          value['questions'].map((e) => CourseQuestionModel.fromJson(e)),
        );
        if (data.isEmpty) {
          return const Center(
            child: Text(
              'No Question Available at this moment',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          );
        }
        
        // Check if answers were already submitted (from API data)
        final hasExistingAnswers = data.first.answer != "0" && data.first.answer != null;
        
        return Column(
          children: [
            if (widget.type == 'Final')
              Text(widget.courseName, style: TextTheme.of(context).titleMedium),
            if (widget.type != 'Review' &&
                !widget.isFeature &&
                widget.type != 'Final')
              Text(
                'Class ${widget.classNo}',
                style: TextTheme.of(context).titleMedium,
              ),
            if (!widget.isFeature && widget.type != 'Class')
              Text(
                "${widget.type} ${widget.title}",
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
            if (widget.type == 'Class' && !widget.isFeature)
              Text(
                widget.title,
                style: TextTheme.of(context).titleMedium,
                textAlign: TextAlign.center,
              ),
            ...List.generate(data.length, (index) {
              final question = data[index];
              final answer = question.answer;
              return Card(
                elevation: 2,
                margin: const EdgeInsets.only(bottom: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            height: 35,
                            width: 35,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: AppColors.secondary,
                              borderRadius: BorderRadius.circular(12),
                              gradient: LinearGradient(
                                colors: [
                                  AppColors.primary,
                                  AppColors.primary.withValues(alpha: 0.7),
                                ],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.primary.withValues(
                                    alpha: 0.3,
                                  ),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Text(
                              '${index + 1}',
                              style: const TextStyle(
                                color: AppColors.onPrimary,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                          if (question.questionAudioUrl != null &&
                              question.questionAudioUrl != false)
                            Consumer(
                              builder: (context, ref, child) {
                                final audioState = ref.watch(
                                  audioPlayerProvider,
                                );
                                return Container(
                                  decoration: BoxDecoration(
                                    color: AppColors.primary.withValues(
                                      alpha: 0.1,
                                    ),
                                    borderRadius: BorderRadius.circular(25),
                                  ),
                                  child: IconButton(
                                    onPressed: () {
                                      if (audioState.state ==
                                              AudioPlayerState.playing &&
                                          audioState.currentUrl ==
                                              question.questionAudioUrl) {
                                        audioController.pause();
                                      } else if (audioState.state ==
                                              AudioPlayerState.paused &&
                                          audioState.currentUrl ==
                                              question.questionAudio) {
                                        audioController.resume();
                                      } else {
                                        audioController.playAudio(
                                          question.questionAudioUrl,
                                          question.question ??
                                              'Question ${index + 1}',
                                        );
                                      }
                                    },
                                    icon: Icon(
                                      audioState.state ==
                                                  AudioPlayerState.playing &&
                                              audioState.currentUrl ==
                                                  question.questionAudioUrl
                                          ? CupertinoIcons.pause_circle
                                          : CupertinoIcons.play_circle,
                                      color: AppColors.primary,
                                      size: 28,
                                    ),
                                  ),
                                );
                              },
                            ),
                        ],
                      ),
                      Consumer(
                        builder: (context, ref, child) {
                          final audioState = ref.watch(audioPlayerProvider);
                          if (audioState.currentUrl ==
                                  question.questionAudioUrl &&
                              audioState.state == AudioPlayerState.playing) {
                            return Slider(
                              min: 0.0,
                              max:
                                  audioState.duration.inMilliseconds.toDouble(),
                              value:
                                  audioState.position.inMilliseconds.toDouble(),
                              onChanged: (value) {
                                audioController.seekTo(
                                  Duration(milliseconds: value.toInt()),
                                );
                              },
                            );
                          }
                          return const SizedBox.shrink();
                        },
                      ),
                      const SizedBox(height: 10),
                      // Question Text Container
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.grey[50],
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey[200]!),
                        ),
                        child: Text(
                          '${question.question}',
                          style: const TextStyle(fontSize: 18),
                        ),
                      ),
                      // Question Image
                      if (question.questionImageUrl != null &&
                          question.questionImageUrl.toString().isNotEmpty &&
                          question.questionImageUrl != false)
                        Padding(
                          padding: const EdgeInsets.only(top: 12),
                          child: GestureDetector(
                            onTap:
                                () => _showImageDialog(
                                  context,
                                  question.questionImageUrl.toString(),
                                ),
                            child: Container(
                              width: double.infinity,
                              constraints: const BoxConstraints(maxHeight: 300),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.1),
                                    blurRadius: 8,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Stack(
                                  children: [
                                    Image.network(
                                      question.questionImageUrl.toString(),
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                      loadingBuilder: (
                                        context,
                                        child,
                                        loadingProgress,
                                      ) {
                                        if (loadingProgress == null)
                                          return child;
                                        return Container(
                                          height: 200,
                                          alignment: Alignment.center,
                                          child: CircularProgressIndicator(
                                            value:
                                                loadingProgress
                                                            .expectedTotalBytes !=
                                                        null
                                                    ? loadingProgress
                                                            .cumulativeBytesLoaded /
                                                        loadingProgress
                                                            .expectedTotalBytes!
                                                    : null,
                                          ),
                                        );
                                      },
                                      errorBuilder: (
                                        context,
                                        error,
                                        stackTrace,
                                      ) {
                                        return Container(
                                          height: 200,
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            color: Colors.grey[200],
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                          ),
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Icon(
                                                Icons.broken_image_outlined,
                                                size: 48,
                                                color: Colors.grey[400],
                                              ),
                                              const SizedBox(height: 8),
                                              Text(
                                                'Failed to load image',
                                                style: TextStyle(
                                                  color: Colors.grey[600],
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                    // Expand icon overlay
                                    Positioned(
                                      top: 8,
                                      right: 8,
                                      child: Container(
                                        padding: const EdgeInsets.all(6),
                                        decoration: BoxDecoration(
                                          color: Colors.black.withValues(
                                            alpha: 0.5,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                        child: const Icon(
                                          Icons.zoom_in,
                                          color: Colors.white,
                                          size: 20,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      const SizedBox(height: 10),
                      // Options
                      ...List.generate(question.options.length, (opt) {
                        final option = question.options[opt];
                        final optionId = option.optionId.toString();

                        // Populate answeredOptions from API data
                        if (answer != null && answer != "0") {
                          showAnsweredOptions(
                            question.id.toString(),
                            answer,
                          );
                        }

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 3.0),
                          child: RadioListTile(
                            tileColor: getRadioTileColor(
                              option: option,
                              answer: answer,
                              correct: question.correct,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                              side: const BorderSide(color: Colors.black12),
                            ),
                            activeColor:
                                question.correct == null
                                    ? AppColors.secondary
                                    : Colors.grey,
                            value: optionId,
                            groupValue:
                                selectedOptions[question.id.toString()] ??
                                answeredOptions[question.id.toString()],
                            title: Text(
                              '${String.fromCharCode(97 + opt).toUpperCase()}) ${option.option}',
                              style: const TextStyle(fontSize: 17),
                            ),
                            onChanged:
                                (widget.isLive &&
                                        widget.endDate.isBefore(DateTime.now()))
                                    ? null
                                    : (value) {
                                      if (!widget.isLive && answer != "0") {
                                        return;
                                      } else {
                                        setState(() {
                                          selectedOptions[question.id
                                                  .toString()] =
                                              value.toString();
                                        });
                                      }
                                    },
                          ),
                        );
                      }),
                      // Add this after the options generation ends
                      if (question.hint != null && question.hint!.isNotEmpty)
                        Container(
                          margin: const EdgeInsets.only(top: 8),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Colors.blue.shade200,
                              width: 1,
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.lightbulb_outline,
                                color: Colors.blue.shade700,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'Hint: ${question.hint}',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.blue.shade900,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 10),
            if (selectedOptions.isNotEmpty || answeredOptions.isNotEmpty)
              Text(
                'Questions answered: ${({...answeredOptions, ...selectedOptions}).length} out of ${data.length}',
                style: const TextStyle(
                  fontSize: 16,
                  color: AppColors.primaryGrey,
                  fontWeight: FontWeight.w400,
                ),
              ),
            const SizedBox(height: 10),
            if (value['report'] != false)
              Text(
                'Total Marks Obtained: ${getTotalMarksObtained(data)}/${data.length}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            if (value['end_at'] != null)
              Text(
                "Exam submitted on ${defaultFullDateFormat(DateTime.tryParse(value['end_at']))}",
                style: const TextStyle(
                  color: Colors.grey,
                  fontStyle: FontStyle.italic,
                  fontSize: 12,
                ),
              ),
            const SizedBox(height: 10),
            if (widget.isLive && widget.endDate.isBefore(DateTime.now()))
              const Text(
                AppStrings.liveExamEndWarning,
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.red, fontSize: 15),
              ),
            const SizedBox(height: 10),
            MyButton(
              onTap:
                  (widget.isLive && widget.endDate.isBefore(DateTime.now()))
                      ? null // Disable only if live exam ended
                      : () async {
                        // Merge answeredOptions and selectedOptions
                        final Map<String?, String?> allAnswers = {
                          ...answeredOptions,
                          ...selectedOptions, // selectedOptions will override answeredOptions
                        };

                        final List<Map<String, dynamic>> answers =
                            allAnswers.entries.map((entry) {
                              return {
                                'course_question_id': entry.key,
                                'option_id': entry.value,
                              };
                            }).toList();

                        if (answers.isNotEmpty &&
                            answers.length == data.length) {
                          var result = await ref
                              .read(courseRepositoryProvider)
                              .submitClassTest(
                                moduleId: widget.moduleId,
                                courseId: widget.courseId,
                                type: widget.type,
                                answers: answers,
                              );
                          result.when(
                            success: (data) {
                              // DON'T clear the options - keep them for display
                              // Move selectedOptions to answeredOptions
                              setState(() {
                                answeredOptions.addAll(selectedOptions);
                                selectedOptions.clear();
                                hasSubmitted = true; // Mark as submitted
                              });
                              
                              ref.invalidate(courseProvider);
                              ref.invalidate(homeProvider);
                              if (!widget.isFeature) Navigator.pop(context);
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (context) => ExamSuccessScreen(
                                        data: data,
                                        isParentReview: widget.type == 'Review',
                                        isLive: widget.isLive,
                                      ),
                                ),
                              );
                            },
                            failure: (error) {
                              if (!widget.isFeature) Navigator.pop(context);
                              Helper.showSheet(message: error, failure: true);
                            },
                          );
                        } else {
                          Helper.showSheet(
                            message: 'Please answer all questions',
                            failure: true,
                          );
                        }
                      },
              label: _getButtonLabel(hasExistingAnswers),
            ),
          ],
        );
      },
      error:
          (error, stackTrace) => MyErrorWidget(
            height: 200,
            error: error.toString(),
            onRetry: () {
              ref.invalidate(moduleQuestionProvider(widget.moduleId));
            },
          ),
      loading: () => const Loader(),
    );
  }

  // Helper method to determine button label
  String _getButtonLabel(bool hasExistingAnswers) {
    // If answers were already submitted (from API)
    if (hasExistingAnswers) {
      // If user is making new selections, allow resubmit
      if (selectedOptions.isNotEmpty) {
        return 'Resubmit';
      }
      // Otherwise, answers are already submitted
      return 'Answer Already Submitted';
    }
    
    // If user submitted in this session and is making changes
    if (hasSubmitted && selectedOptions.isNotEmpty) {
      return 'Resubmit';
    }
    
    // Default: first time submission
    return 'Submit';
  }

  // Show image in full screen dialog
  void _showImageDialog(BuildContext context, String imageUrl) {
    showDialog(
      context: context,
      builder:
          (context) => Dialog(
            backgroundColor: Colors.transparent,
            child: Stack(
              children: [
                InteractiveViewer(
                  minScale: 0.5,
                  maxScale: 4.0,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.black,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        imageUrl,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 300,
                            alignment: Alignment.center,
                            child: const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.broken_image_outlined,
                                  size: 64,
                                  color: Colors.white54,
                                ),
                                SizedBox(height: 16),
                                Text(
                                  'Failed to load image',
                                  style: TextStyle(color: Colors.white70),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.6),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.close,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
    );
  }

  Color getRadioTileColor({
    required Option option,
    required String? answer,
    required int? correct,
  }) {
    var optionId = option.optionId.toString();
    if (answer == "0" || answer == null) {
      return Colors.white;
    } else if (answer == optionId && correct == 1) {
      return Colors.green.shade100;
    } else if (answer == optionId && correct == 0) {
      return Colors.red.shade100;
    } else if (option.isAnswer == 1) {
      return Colors.green.shade100;
    } else {
      return Colors.grey.shade50;
    }
  }

  void showAnsweredOptions(String qNo, String optionId) {
    answeredOptions[qNo] = optionId;
  }

  int getTotalMarksObtained(List<CourseQuestionModel> questions) {
    int total = 0;
    for (var que in questions) {
      if (que.correct == 1) {
        total++;
      }
    }
    return total;
  }

  void populateSelectedOptionsFromAnswered() {
    setState(() {
      selectedOptions.clear();
      selectedOptions.addAll(answeredOptions);
    });
  }
}