import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/core/widget/my_button.dart';
import 'package:peace_radio/feature/course/features/course/repository/course_repository.dart';
import 'package:peace_radio/feature/course/features/course/viewmodel/course_provider.dart';
import 'package:peace_radio/feature/course/features/home/viewmodel/home_provider.dart';
import 'package:peace_radio/feature/course/utils/constant/default.dart';

class PaymentScreen extends StatefulWidget {
  final int courseId;
  final int price;

  const PaymentScreen({super.key, required this.courseId, required this.price});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final TextEditingController promoCon = TextEditingController();
  double amount = 0.0;
  double discount = 0.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payment Screen')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: SingleChildScrollView(
            child: Column(
              spacing: 10,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '₹${widget.price}.00',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: showPromoSheet,
                  child: const Text(
                    'Have a Promo Code?',
                    style: TextStyle(color: Colors.blueAccent),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Consumer(
            builder:
                (context, ref, child) => MyButton(
                  onTap: () async {
                    await ref.read(courseRepositoryProvider).enrollPaidCourse(widget.courseId, '');
                    if (context.mounted) Navigator.pop(context);
                  },
                  label: 'Enroll Now',
                ),
          ),
        ),
      ),
    );
  }

  void showPromoSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Container(
            margin: EdgeInsets.only(
              bottom: MediaQuery.viewInsetsOf(context).bottom,
            ),
            padding: const EdgeInsets.all(18.0),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                spacing: 12,
                children: [
                  const Text(
                    'Enter Promo Code',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
                  ),
                  TextField(
                    controller: promoCon,
                    decoration: InputDecoration(
                      hintText: 'Enter your promo code',
                      border: OutlineInputBorder(
                        borderRadius: Default.borderRadius8,
                      ),
                    ),
                  ),
                  Consumer(
                    builder: (_, ref, __) => MyButton(
                          onTap: () async {
                            FocusScope.of(context).unfocus();
                            final result = await ref.read(courseRepositoryProvider).enrollPaidCoursePromo(widget.courseId, promoCon.text.trim(),);
                            if(result?['amount']==0){
                              Navigator.pop(context);
                              final status = await ref.read(courseRepositoryProvider).enrollPaidCourse(widget.courseId, promoCon.text.trim());
                              if(status){
                                ref.invalidate(courseProvider);
                                ref.invalidate(homeProvider);
                                Navigator.pop(context);
                              }
                            }
                          },
                          label: 'Apply Code',
                        ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    promoCon.dispose();
    super.dispose();
  }
}
