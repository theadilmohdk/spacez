import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/core/provider/user_profile_provider.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/core/widget/my_button.dart';

class ExamSuccessScreen extends StatefulWidget {
  final Map<String, dynamic> data;
  final bool isParentReview;
  final bool isLive;

  const ExamSuccessScreen({
    super.key,
    required this.data,
    this.isParentReview = false,
    this.isLive = false,
  });

  @override
  State<ExamSuccessScreen> createState() => _ExamSuccessScreenState();
}

class _ExamSuccessScreenState extends State<ExamSuccessScreen> {
  late ConfettiController _controllerCenterRight;

  @override
  void initState() {
    super.initState();
    _controllerCenterRight = ConfettiController(
      duration: const Duration(seconds: 10),
    )..play();
    stop();
  }

  void stop() async {
    await Future.delayed(const Duration(seconds: 2));
    _controllerCenterRight.stop();
  }

  @override
  void dispose() {
    _controllerCenterRight.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Stack(
        children: [
          Align(
            alignment: Alignment.center,
            child: ConfettiWidget(
              confettiController: _controllerCenterRight,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: true,
              colors: const [
                Colors.green,
                Colors.blue,
                Colors.pink,
                Colors.orange,
                Colors.purple,
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              children: [
                SizedBox(height: MediaQuery.of(context).size.height * 0.15),
                if (!widget.isParentReview)  Text(getGreatMessage(), style: const TextStyle(fontSize: 24)),
                const SizedBox(height: 5),
                if(!widget.isParentReview)Consumer(
                  builder: (context, ref, child) {
                    final user = ref.watch(userProfileProvider);
                    return Text(
                      (user.value?.name ?? '').toUpperCase(),
                      style: const TextStyle(fontSize: 24),
                    );
                  },
                ),
                const SizedBox(height: 15),
                if (!widget.isLive && widget.data.containsKey('data') && widget.data['data'] != null)
                  Text(
                    '${widget.data['data']['mark'] ?? '0'} out of ${widget.data['data']['out_of_mark'] ?? '0'}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                const SizedBox(height: 15),
                // Text(
                //   widget.isParentReview
                //       ? 'Parent Review Submitted Successfully'
                //       : 'Exam Submitted Successfully',
                //   textAlign: TextAlign.center,
                //   style: const TextStyle(
                //     fontSize: 28,
                //     fontWeight: FontWeight.w600,
                //     // color: AppColors.primary,
                //   ),
                // ),
                // const SizedBox(height: 10),
                Text(
                  '${widget.data['message']}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 24,
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 50),
                Center(
                  child: MyButton(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    label: 'Back',
                    width: 250,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String getGreatMessage(){
    if (!widget.data.containsKey('data') || widget.data['data'] == null) {
      return 'Congratulations 🎉';
    }else if(widget.data['data']['mark'] == 0){
      return 'Sorry, improve next time';
    }else if(widget.data['data']['mark'] == 1){
      return 'Good';
    }else if(widget.data['data']['mark'] == 2){
      return 'Nice attempt, Congrats';
    }else if(widget.data['data']['mark'] < 3){
      return 'Excellent, Congratulations';
    }else{
      return 'Congratulations 🎉';
    }
  }
}
