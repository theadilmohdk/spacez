import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/core/widget/my_button.dart';
import 'package:peace_radio/feature/course/features/course/repository/course_repository.dart';
import 'package:peace_radio/feature/course/features/course/viewmodel/course_provider.dart';
import 'package:peace_radio/feature/course/utils/constant/app_strings.dart';
import 'package:peace_radio/feature/course/utils/constant/default.dart';
import 'package:peace_radio/feature/course/utils/helper/date_formater.dart';
import 'package:peace_radio/feature/course/utils/helper/helper.dart';

class SupportLateExamRequest extends StatefulWidget {
  final String id;

  const SupportLateExamRequest({super.key, required this.id});

  @override
  State<SupportLateExamRequest> createState() => _SupportLateExamRequestState();
}

class _SupportLateExamRequestState extends State<SupportLateExamRequest> {
  String? groupValue;
  TextEditingController reason = TextEditingController();
  String startDate = '';
  String endDate = '';
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 10,
          children: [
            const Center(
              child: Text(
                'Late Exam Requests',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const Text(
              AppStrings.lateExamRequestCondition,
              style: TextStyle(fontSize: 14),
            ),
            const Text(
              'Reason for Request',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(
              height: 30,
              child: RadioListTile(
                contentPadding: EdgeInsets.zero,
                value: 'Hajj/Umrah',
                title: const Text("Hajj/Um-rah"),
                groupValue: groupValue,
                onChanged: changeValue,
              ),
            ),
            SizedBox(
              height: 30,
              child: RadioListTile(
                contentPadding: EdgeInsets.zero,
                value: 'Medical Issues',
                title: const Text("Medical Issues"),
                groupValue: groupValue,
                onChanged: changeValue,
              ),
            ),
            SizedBox(
              height: 30,
              child: RadioListTile(
                contentPadding: EdgeInsets.zero,
                value: 'Other',
                title: const Text("Other"),
                groupValue: groupValue,
                onChanged: changeValue,
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              maxLines: 2,
              maxLength: 100,
              onTapOutside: (event) {
                FocusScope.of(context).unfocus();
              },
              controller: reason,
              decoration: InputDecoration(
                hintText: 'Please Specify the reason',
                border: OutlineInputBorder(
                  borderRadius: Default.borderRadius8,
                ),
              ),
            ),
            const Text(
              'Select Date Range',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text('From: $startDate'),
                Text('To: $endDate'),
                IconButton(
                  onPressed: pickDateRange,
                  icon: const Icon(Icons.calendar_month),
                ),
              ],
            ),
            Consumer(
              builder: (context, ref, child) {
                return MyButton(
                  onTap: isLoading ? null : () async {
                    if(reason.text.isNotEmpty && startDate.isNotEmpty && endDate.isNotEmpty){
                      setState(() { isLoading = true; });
                      try {
                        final res = await ref.read(courseRepositoryProvider).submitLeaveRequest(
                        reason.text.trim(), startDate, endDate, widget.id,
                      );
                      ref.invalidate(courseProvider);
                      Helper.showSheet(message: res,success: true,onBack: () {
                        Navigator.pop(context);
                        Navigator.pop(context);
                      },showButton: true);
                      } catch (e) {
                        Helper.showSheet(message: e.toString(),failure: true);
                      }
                      setState(() { isLoading = false; });
                    }else{
                      Helper.showSheet(message: 'Fill all the fields',failure: true);
                    }
                  },
                  label: 'Submit Request',
                );
              }
            ),
          ],
        ),
      ),
    );
  }

  pickDateRange() async {
    var date = await myRangeDatePicker(context);
    if (date != null) {
      startDate = date['start'].toString();
      endDate = date['end'].toString();
      setState(() {});
    }
  }

  changeValue(String? value) {
    setState(() {
      groupValue = value;
    });
  }

  @override
  void dispose() {
    reason.dispose();
    super.dispose();
  }
}
