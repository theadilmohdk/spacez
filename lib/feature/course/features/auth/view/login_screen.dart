import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

import 'package:intl_phone_field/country_picker_dialog.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:peace_radio/feature/course/core/routes/app_routes.dart';
import 'package:peace_radio/feature/course/core/widget/loader.dart';
import 'package:peace_radio/feature/course/core/widget/my_button.dart';
import 'package:peace_radio/feature/course/features/auth/view/user_new_profile_screen.dart';
import 'package:peace_radio/feature/course/features/auth/viewmodel/auth_provider.dart';
import 'package:peace_radio/feature/course/features/auth/viewmodel/auth_state.dart';
import 'package:peace_radio/feature/course/features/auth/widgets/login_slider.dart';
import 'package:peace_radio/feature/course/utils/constant/app_strings.dart';
import 'package:peace_radio/feature/course/utils/helper/helper.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {


  final TextEditingController phoneController = TextEditingController();
  String countryCode = '91';

  @override
  Widget build(BuildContext context) {
    bool isLoading = ref.watch(authNotifierProvider).isLoading;
    ref.listen(authNotifierProvider, (_, next) {
      if (next is AuthFirstTime) {
        Get.offAllNamed(
          UserNewProfileScreen.route,
          arguments: {"number": phoneController.text, "country_code": countryCode},
        );
      }
      if (next is Authenticated) {
        Get.toNamed(
          AppRoutes.otpScreen,
          arguments: {"number": phoneController.text, "country_code": countryCode},
        );
      }
      if (next is AuthError) {
        Helper.showSheet(message: next.error,failure: true);
      }
    });
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    const SizedBox(height: 30),
                    const Text(
                      AppStrings.login,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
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
                      invalidNumberMessage:
                          'Please enter a valid Mobile Number',
                      pickerDialogStyle: PickerDialogStyle(
                        backgroundColor: Colors.white,
                      ),
                      decoration: const InputDecoration(
                        labelText: 'Phone Number',
                        border: OutlineInputBorder(borderSide: BorderSide()),
                      ),
                      initialCountryCode: 'IN',
                    ),
                    const SizedBox(height: 25),
                    MyButton(
                      onTap: () {
                        if (phoneController.text.trim().isNotEmpty && phoneController.text.trim().length > 6) {
                          FocusScope.of(context).unfocus();
                          ref.read(authNotifierProvider.notifier).verifyNumber(phoneController.text, countryCode);
                        } else {
                          Helper.showSheet(
                            message: 'please enter mobile number',
                            failure: true
                          );
                        }
                      },
                      label: AppStrings.loginButtonText,
                      child: isLoading ? const Loader() : null,
                    ),
                    const SizedBox(height: 50),
                    const LoginSlider(),
                  ],
                ),
              ),
            ],
          ),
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
