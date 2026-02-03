import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/core/widget/my_button.dart';
import 'package:peace_radio/feature/course/features/profile/viewmodel/feedback_provider.dart';
import 'package:peace_radio/feature/course/utils/constant/default.dart';

class FeedbackScreen extends ConsumerStatefulWidget {
  const FeedbackScreen({super.key});

  static const String route = '/feedback-screen';

  @override
  ConsumerState<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends ConsumerState<FeedbackScreen> {

  final ScrollController scrollController = ScrollController();
  final TextEditingController ratingController = TextEditingController();

  int rating = 5;



  @override
  void initState() {
    scrollController.addListener(scrollListener);
    Future.microtask(() => fetchFeedbacks());
    super.initState();
  }

  void scrollListener(){
    if(scrollController.position.pixels == scrollController.position.maxScrollExtent){
      fetchFeedbacks();
    }
  }

  void fetchFeedbacks(){
    ref.read(feedbackNotifierProvider.notifier).fetchFeedbacks();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(feedbackNotifierProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Give Feedback'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            const Text('Give your feedback about our app'),
            const Text('Are you satisfied with this app',style: TextStyle(fontSize: 18,fontWeight: FontWeight.w500),),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                return IconButton(
                  onPressed: () {
                      setState(() {
                        rating = index + 1;
                      });
                    },
                    icon: Icon(Icons.star,size: 30,color: index < rating ? Colors.amber : Colors.grey,),
                );
              },),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: ratingController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Write your feedback',
                  border: OutlineInputBorder(
                    borderRadius: Default.borderRadius12
                  )
              ),
            ),
            const SizedBox(height: 10),
            MyButton(onTap: (){}, label: 'Submit Feedback', width: 200,),
            const SizedBox(height: 15),
            Expanded(
              child: state.isLoading && state.feedbacks.isEmpty
                  ? const Center(child: Text('No Feedbacks'),)
                  : state.isError
                  ? const Center(child: Text('Failed to load feedbacks'),)
                  : ListView.builder(
                    shrinkWrap: true,
                    controller: scrollController,
                    itemCount: state.feedbacks.length,
                    itemBuilder: (context, index) {
                      return Card(
                        child: ListTile(
                          title:  Text('${state.feedbacks[index].userName}'),
                          subtitle:  Text('${state.feedbacks[index].comment}'),
                          trailing: RichText(
                            text:  TextSpan(
                                text: '${state.feedbacks[index].star} ',
                                style: const TextStyle(fontSize: 16,color: Colors.black),
                                children: [
                                  const WidgetSpan(
                                      child: Icon(Icons.star,color: Colors.amber,)
                                  )
                                ]
                            ),
                          ),
                        ),
                      );
                    },
              ),
            )
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    scrollController.dispose();
    ratingController.dispose();
    super.dispose();
  }
}
