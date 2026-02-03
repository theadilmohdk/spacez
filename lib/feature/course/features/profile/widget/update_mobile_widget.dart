import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/core/widget/my_button.dart';
import 'package:peace_radio/feature/course/features/profile/viewmodel/profile_provider.dart';

class UpdateMobileWidget extends ConsumerStatefulWidget {
  const UpdateMobileWidget({super.key});

  @override
  ConsumerState<UpdateMobileWidget> createState() => _UpdateMobileWidgetState();
}

class _UpdateMobileWidgetState extends ConsumerState<UpdateMobileWidget> {
  final TextEditingController phoneController = TextEditingController();

  String countryCode = '91';
  String otp = '';
  bool showOtp = false;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.all(20.0),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircleAvatar(
              radius: 30,
              backgroundColor: Colors.blueAccent,
              child: Icon(Icons.phone_iphone, color: Colors.white),
            ),
            const SizedBox(height: 10),
            Text(
              'Change Phone Number',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 5),
            const Text('Enter your new phone number'),
            const SizedBox(height: 10),
            IntlPhoneField(
              validator: (value) {
                if (value == null || value.number.isEmpty) {
                  return 'Please enter a number';
                }
                return null;
              },
              controller: phoneController,
              invalidNumberMessage: 'Please enter a valid mobile number',
              initialCountryCode: 'IN',
              decoration: const InputDecoration(
                labelText: 'Phone Number',
                border: OutlineInputBorder(),
              ),
              onCountryChanged: (value) {
                setState(() {
                  countryCode = value.dialCode;
                });
              },
            ),
            const SizedBox(height: 10),
            if(showOtp) OtpTextField(
              keyboardType: TextInputType.number,
              numberOfFields: 4,
              fieldWidth: 50,
              borderColor: AppColors.borderColor,
              showFieldAsBox: true,
              onSubmit: (value) {
                setState(() {
                  otp=value;
                });
              },// end onSubmit
            ),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                MyButton(
                  width: 150,
                  onTap: () => Navigator.pop(context),
                  label: 'Cancel',
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                ),
                MyButton(
                  onTap: () async {
                    FocusScope.of(context).unfocus();
                    if(phoneController.text.isNotEmpty && showOtp == false){
                      final result = await ref.read(memberNotifierProvider.notifier).changeMobileNumber(
                        mobileNumber: phoneController.text,
                        countryCode: countryCode,
                      );
                      if(result) setState(() => showOtp = true);
                    } else if(otp.isNotEmpty && showOtp){
                      final result = await ref.read(memberNotifierProvider.notifier).changeMobileNumberVerify(
                        mobileNumber: phoneController.text,
                        countryCode: countryCode,
                        otp: otp
                      );
                      if(result) {
                        setState(() => showOtp = false);
                        Navigator.pop(context);
                      }
                    }
                  },
                  label: showOtp? 'Verify' : 'Submit',
                  width: 150,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }
}
