import 'package:flutter/material.dart';
import 'package:peace_radio/common/helper/helper.dart';
import 'package:peace_radio/core/extension/context.dart';
import 'package:peace_radio/feature/quiz/widget/quiz_question_card.dart'
    show QuizQuestion;

class QuizReportScreen extends StatelessWidget {
  const QuizReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quiz Report'), centerTitle: true),
      body: ListView.separated(
        itemCount: _questions.length,
        shrinkWrap: true,
        padding: const EdgeInsets.all(16),
        separatorBuilder: (context, index) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                builder: (context) => const QuizDetailsBottomSheet(),
              );
            },
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        color: Colors.green,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '5',
                            style: context.textTheme.titleLarge?.copyWith(
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            'Sept',
                            style: context.textTheme.titleSmall?.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Ramadan Quiz',
                            style: context.textTheme.titleMedium,
                          ),
                          Text(
                            '5 Questions',
                            style: context.textTheme.titleSmall,
                          ),
                        ],
                      ),
                    ),
                    const Text(
                      '4/5',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

final List<QuizQuestion> _questions = [
  QuizQuestion(
    question: "What is Flutter?",
    options: ["Framework", "Language", "IDE", "Library"],
    correctAnswer: "Framework",
  ),
  QuizQuestion(
    question: "Who develops Flutter?",
    options: ["Google", "Facebook", "Microsoft", "Apple"],
    correctAnswer: "Google",
  ),
  // add more...
];

/*
* return Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _questions[index].question,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                ...List.generate(_questions[index].options.length, (i) {
                  final isCorrect =
                      _questions[index].options[i] ==
                      _questions[index].correctAnswer;
                  return Row(
                    children: [
                      Icon(
                        isCorrect
                            ? Icons.check_circle
                            : i == 2
                            ? Icons.check_circle
                            : Icons.close,
                        color: isCorrect
                            ? Colors.green
                            : i == 2
                            ? Colors.blue
                            : Colors.red,
                        size: 22,
                      ),
                      const SizedBox(width: 10),
                      Flexible(
                        child: Text(
                          _questions[index].options[i],
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  );
                }),
              ],
            ),
          );*/

// import 'package:flutter/material.dart';
//
// class QuizReportCard extends StatelessWidget {
//   final DateTime date;
//   final bool isPassed;
//   final List<QuizQuestion> questions;
//   final int totalQuestions;
//   final int correctAnswers;
//
//   const QuizReportCard({
//     super.key,
//     required this.date,
//     required this.isPassed,
//     required this.questions,
//     required this.totalQuestions,
//     required this.correctAnswers,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 3,
//       margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: InkWell(
//         onTap: () => _showQuizDetails(context),
//         borderRadius: BorderRadius.circular(12),
//         child: Padding(
//           padding: const EdgeInsets.all(16),
//           child: Row(
//             children: [
//               // Date Section
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     date.day.toString(),
//                     style: const TextStyle(
//                       fontSize: 32,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black87,
//                     ),
//                   ),
//                   Text(
//                     _getMonthName(date.month),
//                     style: const TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w500,
//                       color: Colors.grey,
//                     ),
//                   ),
//                 ],
//               ),
//
//               const SizedBox(width: 16),
//
//               // Quiz Info Section
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Quiz Report',
//                       style: const TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                     const SizedBox(height: 4),
//                     Text(
//                       '$correctAnswers/$totalQuestions correct',
//                       style: const TextStyle(
//                         fontSize: 14,
//                         color: Colors.grey,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//
//               // Status Icon
//               Container(
//                 padding: const EdgeInsets.all(8),
//                 decoration: BoxDecoration(
//                   color: isPassed ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
//                   shape: BoxShape.circle,
//                 ),
//                 child: Icon(
//                   isPassed ? Icons.check : Icons.close,
//                   color: isPassed ? Colors.green : Colors.red,
//                   size: 24,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   String _getMonthName(int month) {
//     const months = [
//       'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
//       'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
//     ];
//     return months[month - 1];
//   }
//
//   void _showQuizDetails(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (context) => QuizDetailsBottomSheet(
//         date: date,
//         questions: questions,
//         totalQuestions: totalQuestions,
//         correctAnswers: correctAnswers,
//       ),
//     );
//   }
// }
//
class QuizDetailsBottomSheet extends StatelessWidget {
  const QuizDetailsBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.5,
      maxChildSize: 0.9,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              // Handle
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),

              // Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Quiz Details - 5 - Sept',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
              ),

              // Questions List
              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: 3,
                  itemBuilder: (context, index) {
                    final isCorrect = index % 2 == 0;
                    return Card(
                      margin: const EdgeInsets.only(bottom: 16),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Question Header
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.grey[200],
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Text(
                                    'Q1',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                const Spacer(),
                                Icon(
                                  isCorrect ? Icons.check_circle : Icons.cancel,
                                  color: isCorrect ? Colors.green : Colors.red,
                                  size: 20,
                                ),
                              ],
                            ),

                            const SizedBox(height: 12),

                            // Question Text
                            const Text(
                              'Question 1',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),

                            const SizedBox(height: 12),

                            // Correct Answer
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.green.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: Colors.green.withOpacity(0.3),
                                ),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.check,
                                    color: Colors.green,
                                    size: 16,
                                  ),
                                  const SizedBox(width: 8),
                                  const Text(
                                    'Correct: ',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.green,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'answer ${index + 1}',
                                      style: const TextStyle(
                                        color: Colors.green,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 8),

                            // Your Answer
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: isCorrect
                                    ? Colors.green.withOpacity(0.1)
                                    : Colors.red.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: isCorrect
                                      ? Colors.green.withOpacity(0.3)
                                      : Colors.red.withOpacity(0.3),
                                ),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    isCorrect ? Icons.check : Icons.close,
                                    color: isCorrect
                                        ? Colors.green
                                        : Colors.red,
                                    size: 16,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Your Answer: ',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: isCorrect
                                          ? Colors.green
                                          : Colors.red,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'answer 1',
                                      style: TextStyle(
                                        color: isCorrect
                                            ? Colors.green
                                            : Colors.red,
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
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _getMonthName(int month) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return months[month - 1];
  }
}

//
// class QuestionDetailCard extends StatelessWidget {
//   final QuizQuestion question;
//   final int questionNumber;
//
//   const QuestionDetailCard({
//     super.key,
//     required this.question,
//     required this.questionNumber,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final isCorrect = question.submittedAnswer == question.correctAnswer;
//
//     return Card(
//       margin: const EdgeInsets.only(bottom: 16),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Question Header
//             Row(
//               children: [
//                 Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                   decoration: BoxDecoration(
//                     color: Colors.grey[200],
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Text(
//                     'Q$questionNumber',
//                     style: const TextStyle(
//                       fontSize: 12,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//                 const Spacer(),
//                 Icon(
//                   isCorrect ? Icons.check_circle : Icons.cancel,
//                   color: isCorrect ? Colors.green : Colors.red,
//                   size: 20,
//                 ),
//               ],
//             ),
//
//             const SizedBox(height: 12),
//
//             // Question Text
//             Text(
//               question.questionText,
//               style: const TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//
//             const SizedBox(height: 12),
//
//             // Correct Answer
//             Container(
//               padding: const EdgeInsets.all(12),
//               decoration: BoxDecoration(
//                 color: Colors.green.withOpacity(0.1),
//                 borderRadius: BorderRadius.circular(8),
//                 border: Border.all(color: Colors.green.withOpacity(0.3)),
//               ),
//               child: Row(
//                 children: [
//                   const Icon(Icons.check, color: Colors.green, size: 16),
//                   const SizedBox(width: 8),
//                   const Text(
//                     'Correct: ',
//                     style: TextStyle(
//                       fontWeight: FontWeight.bold,
//                       color: Colors.green,
//                     ),
//                   ),
//                   Expanded(
//                     child: Text(
//                       question.correctAnswer,
//                       style: const TextStyle(color: Colors.green),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//
//             const SizedBox(height: 8),
//
//             // Your Answer
//             Container(
//               padding: const EdgeInsets.all(12),
//               decoration: BoxDecoration(
//                 color: isCorrect
//                     ? Colors.green.withOpacity(0.1)
//                     : Colors.red.withOpacity(0.1),
//                 borderRadius: BorderRadius.circular(8),
//                 border: Border.all(
//                   color: isCorrect
//                       ? Colors.green.withOpacity(0.3)
//                       : Colors.red.withOpacity(0.3),
//                 ),
//               ),
//               child: Row(
//                 children: [
//                   Icon(
//                     isCorrect ? Icons.check : Icons.close,
//                     color: isCorrect ? Colors.green : Colors.red,
//                     size: 16,
//                   ),
//                   const SizedBox(width: 8),
//                   Text(
//                     'Your Answer: ',
//                     style: TextStyle(
//                       fontWeight: FontWeight.bold,
//                       color: isCorrect ? Colors.green : Colors.red,
//                     ),
//                   ),
//                   Expanded(
//                     child: Text(
//                       question.submittedAnswer,
//                       style: TextStyle(
//                         color: isCorrect ? Colors.green : Colors.red,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// // Data Model
// class QuizQuestion {
//   final String questionText;
//   final String correctAnswer;
//   final String submittedAnswer;
//
//   QuizQuestion({
//     required this.questionText,
//     required this.correctAnswer,
//     required this.submittedAnswer,
//   });
// }
//
// // Example Usage in Quiz Report Screen
// class QuizReportScreen extends StatelessWidget {
//   const QuizReportScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     // Sample data
//     final List<Map<String, dynamic>> quizReports = [
//       {
//         'date': DateTime(2024, 1, 15),
//         'isPassed': true,
//         'correctAnswers': 8,
//         'totalQuestions': 10,
//         'questions': [
//           QuizQuestion(
//             questionText: "What is the capital of France?",
//             correctAnswer: "Paris",
//             submittedAnswer: "Paris",
//           ),
//           QuizQuestion(
//             questionText: "What is 2 + 2?",
//             correctAnswer: "4",
//             submittedAnswer: "4",
//           ),
//           // Add more questions...
//         ],
//       },
//       {
//         'date': DateTime(2024, 1, 10),
//         'isPassed': false,
//         'correctAnswers': 5,
//         'totalQuestions': 10,
//         'questions': [
//           QuizQuestion(
//             questionText: "What is the largest planet?",
//             correctAnswer: "Jupiter",
//             submittedAnswer: "Saturn",
//           ),
//           // Add more questions...
//         ],
//       },
//     ];
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Quiz Reports'),
//         backgroundColor: Colors.blue,
//         foregroundColor: Colors.white,
//       ),
//       body: ListView.builder(
//         padding: const EdgeInsets.symmetric(vertical: 8),
//         itemCount: quizReports.length,
//         itemBuilder: (context, index) {
//           final report = quizReports[index];
//           return QuizReportCard(
//             date: report['date'],
//             isPassed: report['isPassed'],
//             questions: report['questions'],
//             totalQuestions: report['totalQuestions'],
//             correctAnswers: report['correctAnswers'],
//           );
//         },
//       ),
//     );
//   }
// }
