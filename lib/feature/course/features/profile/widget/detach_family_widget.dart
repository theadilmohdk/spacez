import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl_phone_field/country_picker_dialog.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/core/widget/my_button.dart';
import 'package:peace_radio/feature/course/features/profile/viewmodel/profile_provider.dart';
import 'package:peace_radio/feature/course/utils/helper/helper.dart';

class DetachFamilyWidget extends StatefulWidget {
  final int memberId;
  const DetachFamilyWidget({super.key, required this.memberId});

  @override
  State<DetachFamilyWidget> createState() => _DetachFamilyWidgetState();
}

class _DetachFamilyWidgetState extends State<DetachFamilyWidget> {
  final TextEditingController phoneController = TextEditingController();

  String countryCode = '91';
  String otp = '';
  bool sendOtp = false;

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!sendOtp) ...[
          const Text(
            'Please enter your phone number to receive OTP',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          IntlPhoneField(
            validator: (value) {
              if (value!.number.isEmpty) {
                return 'Please enter a number';
              }
              return null;
            },
            onCountryChanged: (value) {
              setState(() {
                countryCode = value.dialCode;
              });
            },
            controller: phoneController,
            initialValue: 'IN',
            invalidNumberMessage: 'Please enter a valid Mobile Number',
            pickerDialogStyle: PickerDialogStyle(backgroundColor: Colors.white),
            decoration: const InputDecoration(
              labelText: 'Phone Number',
              border: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.black),
              ),
            ),
            initialCountryCode: 'IN',
          ),
        ],
        const SizedBox(height: 10),
        if (sendOtp) ...[
          const Text('Enter Your OTP'),
          const SizedBox(height: 10),
          OtpTextField(
            keyboardType: TextInputType.number,
            numberOfFields: 4,
            fieldWidth: 50,
            filled: true,
            fillColor: Colors.grey.shade300,
            showFieldAsBox: true,
            onSubmit: (value) {
              setState(() {
                otp = value;
              });
            }, // end onSubmit
          ),
        ],
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(child: MyButton(onTap: () => Navigator.pop(context), label: 'Back',backgroundColor: Colors.white,foregroundColor: AppColors.primary,)),
            const SizedBox(width: 12),
            if (sendOtp) Expanded(
              child: Consumer(
                builder: (context, ref, child) {
                  return MyButton(
                    onTap: () async {
                      FocusScope.of(context).unfocus();
                      await ref
                          .read(memberNotifierProvider.notifier)
                          .detachMemberVerify(
                        '${widget.memberId}',
                        countryCode,
                        phoneController.text,
                        otp,
                      );
                      ref.invalidate(membersProvider);
                      Navigator.pop(context);
                    },
                    label: 'Verify Otp',
                  );
                },
              ),
            ) else Expanded(
              child: Consumer(
                builder: (context, ref, child) {
                  return MyButton(
                    onTap: () async {
                      FocusScope.of(context).unfocus();
                      try {
                        await ref
                            .read(memberNotifierProvider.notifier)
                            .detachMember(
                          '${widget.memberId}',
                          countryCode,
                          phoneController.text,
                        );
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          setState(() => sendOtp = true);
                        });
                      } catch (e) {
                        Helper.showSheet(message: e.toString(),failure: true);
                      }
                    },
                    label: 'Send Otp',
                  );
                },
              ),
            ),
          ],
        )
      ],
    );
  }
}
