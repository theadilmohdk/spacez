import 'package:flutter/material.dart';
import 'package:peace_radio/common/widget/button.dart';
import 'package:peace_radio/core/theme/app_colors.dart';
import 'package:peace_radio/feature/quiz/view/quiz_leaderboard_screen.dart';
import 'package:peace_radio/feature/quiz/view/quiz_report_screen.dart';
import 'package:peace_radio/feature/quiz/widget/quiz_question_card.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final List<QuizQuestion> questions = [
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

  /// Stores answers selected by user
  final Map<int, String> _answers = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: SweepGradient(
            colors: [
              AppColors.primary,
              AppColors.primary.withValues(alpha: 0.6),
              AppColors.primary,
            ],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              backgroundColor: Colors.transparent,
              leading: const BackButton(color: Colors.white),
              title: const Text('Quiz'),
              centerTitle: true,
              actions: [
                IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const QuizReportScreen(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.stacked_bar_chart),
                ),
                IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const QuizLeaderboardScreen(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.leaderboard_outlined),
                ),
              ],
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Align(
                      alignment: AlignmentGeometry.centerRight,
                      child: Text(
                        'Answered ${_answers.length}/${questions.length}',
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const SizedBox(height: 5),
                    LinearProgressIndicator(
                      value: 0.6,
                      color: Colors.white,
                      minHeight: 10,
                      backgroundColor: Colors.grey.shade800,
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ],
                ),
              ),
            ),
            SliverFillRemaining(
              child: ListView.separated(
                padding: const EdgeInsets.all(16),
                itemBuilder: (context, index) {
                  final question = questions[index];
                  return QuizQuestionCard(
                    index: index,
                    question: question.question,
                    options: question.options,
                    selectedAnswer: _answers[index],
                    onSelect: (answer) {
                      setState(() {
                        _answers[index] = answer;
                      });
                    },
                  );
                },
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemCount: questions.length,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          color: AppColors.primary,
          child: AppButton(
            onPressed: () {},
            label: 'Submit',
            icon: Icons.check,
          ),
        ),
      ),
    );
  }
}
