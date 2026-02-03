import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

import 'package:peace_radio/feature/course/core/routes/app_routes.dart';
import 'package:peace_radio/feature/course/core/widget/loader.dart';
import 'package:peace_radio/feature/course/core/widget/my_button.dart';
import 'package:peace_radio/feature/course/features/auth/model/user_register_model.dart';
import 'package:peace_radio/feature/course/features/auth/viewmodel/auth_provider.dart';
import 'package:peace_radio/feature/course/features/auth/viewmodel/auth_state.dart';
import 'package:peace_radio/feature/course/features/auth/viewmodel/profile_update_provider.dart';
import 'package:peace_radio/feature/course/features/auth/widgets/profile_dropdown.dart';
import 'package:peace_radio/feature/course/features/auth/widgets/profile_field.dart';
import 'package:peace_radio/feature/course/utils/helper/helper.dart';

class UserNewProfileScreen extends ConsumerStatefulWidget {
  final String number;
  final String countryCode;

  const UserNewProfileScreen({
    super.key,
    required this.number,
    required this.countryCode,
  });

  static const String route = '/new-user-profile-screen';

  @override
  ConsumerState createState() => _UserNewProfileScreenState();
}

class _UserNewProfileScreenState extends ConsumerState<UserNewProfileScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController wardNumberController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController pinCodeController = TextEditingController();
  final TextEditingController presentAddressController =
      TextEditingController();

  String selectedDistrict = '';
  String? selectedDistrictId;
  String selectedPanchayath = '';
  String selectedGender = '';
  String selectedQualification = '';
  bool isBlind = false;

  List<Map<String, dynamic>> genderList = [
    {"id": 'male', "name": "Male"},
    {"id": 'female', "name": "Female"},
  ];

  List<Map<String, dynamic>> qualificationList = [
    {"id": 'SSLC ക്ക് താഴെ', "name": 'SSLC ക്ക് താഴെ'},
    {"id": 'SSLC', "name": 'SSLC'},
    {"id": '+2', "name": '+2'},
    {"id": 'ITI', "name": 'ITI'},
    {"id": 'Diploma', "name": 'Diploma'},
    {"id": 'Degree', "name": 'Degree'},
    {"id": 'PG and Higher', "name": 'PG and Higher'},
    {"id": 'Other', "name": 'Other'},
  ];

  @override
  Widget build(BuildContext context) {
    bool isLoading = ref.watch(authNotifierProvider).isLoading;
    ref.listen(authNotifierProvider, (_, next) {
      if (next is Authenticated) {
        Get.offAllNamed(AppRoutes.login);
      }
      if (next is AuthError) {
        Helper.showSheet(message: next.error, failure: true);
      }
    });
    return Scaffold(
      appBar: AppBar(
        title: const Text('Enter Your Details'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(18.0),
            child: Form(
              key: formKey,
              child: Column(
                spacing: 15,
                children: [
                  ProfileFieldWidget(
                    label: 'Candidate name',
                    controller: nameController,
                  ),
                  ProfileFieldWidget(
                    label: 'Email',
                    controller: emailController,
                  ),
                  ProfileFieldWidget(
                    label: 'Age',
                    controller: ageController,
                    keyboard: TextInputType.number,
                  ),
                  Consumer(
                    builder: (_, dis, __) {
                      final districts = dis.watch(districtNotifierProvider);
                      return districts.when(
                        data:
                            (data) => ProfileDropdownWidget(
                              hint: 'District',
                              data: data ?? [],
                              valueKey: 'id',
                              onChanged: (val) {
                                selectedDistrict = val ?? "";

                                final selectedItem = data?.firstWhere(
                                  (element) => "${element['id']}" == val,
                                );

                                selectedDistrictId =
                                    selectedItem?['district_id']?.toString();

                                if (selectedDistrictId != null &&
                                    selectedDistrictId!.isNotEmpty) {
                                  dis.read(
                                    panchayathNotifierProvider(
                                      selectedDistrictId!,
                                    ),
                                  );
                                }

                                setState(() {});
                              },

                              // onChanged: (val) {
                              //   selectedDistrict = val ?? "";
                              //   selectedDistrictId = data?.firstWhere((element) => "${element['id']}" == val)['district_id'].toString();
                              //   dis.read(panchayathNotifierProvider(val ?? ''));
                              //   setState(() {});
                              // },
                            ),
                        error: (error, stackTrace) => const SizedBox(),
                        loading: () => const Loader(),
                      );
                    },
                  ),
                  selectedDistrict != ''
                      ? Consumer(
                        builder: (_, pan, __) {
                          final panchayath = pan.watch(
                            panchayathNotifierProvider(selectedDistrictId!),
                          );
                          return panchayath.when(
                            data:
                                (data) => ProfileDropdownWidget(
                                  valueKey: 'id',
                                  hint: 'Panchayath',
                                  data: data ?? [],
                                  onChanged: (val) {
                                    setState(() {
                                      selectedPanchayath = val ?? '';
                                    });
                                  },
                                ),
                            error:
                                (error, stackTrace) => const SizedBox.shrink(),
                            loading: () => const Loader(),
                          );
                        },
                      )
                      : const SizedBox(),
                  ProfileFieldWidget(
                    label: 'Ward number',
                    controller: wardNumberController,
                    keyboard: TextInputType.number,
                  ),
                  ProfileFieldWidget(
                    label: 'Address',
                    controller: addressController,
                    isAddress: true,
                  ),
                  ProfileFieldWidget(
                    label: 'PinCode',
                    controller: pinCodeController,
                    keyboard: TextInputType.number,
                  ),
                  ProfileFieldWidget(
                    label: 'Present address',
                    controller: presentAddressController,
                    isAddress: true,
                    suffix: InkWell(
                      onTap: () {
                        presentAddressController.text = addressController.text;
                      },
                      child: const Text(
                        'same as address',
                        style: TextStyle(fontSize: 11),
                      ),
                    ),
                  ),
                  ProfileDropdownWidget(
                    hint: 'Gender',
                    data: genderList,
                    onChanged: (val) {
                      setState(() {
                        selectedGender = val ?? '';
                      });
                    },
                    valueKey: 'id',
                  ),
                  ProfileDropdownWidget(
                    hint: 'Qualification',
                    data: qualificationList,
                    onChanged: (val) {
                      setState(() {
                        selectedQualification = val ?? '';
                      });
                    },
                    valueKey: 'id',
                  ),
                  MyButton(
                    onTap: () {
                      FocusScope.of(context).unfocus();
                      if (formKey.currentState!.validate()) {
                        registerUser();
                      }
                    },
                    label: 'Create Account',
                    child: isLoading ? const Loader() : null,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    ageController.dispose();
    wardNumberController.dispose();
    addressController.dispose();
    pinCodeController.dispose();
    presentAddressController.dispose();
    super.dispose();
  }

  void registerUser() {
    ref
        .read(authNotifierProvider.notifier)
        .registerUser(
          UserRegisterModel(
            name: nameController.text.trim(),
            email: emailController.text.trim(),
            age: ageController.text.trim(),
            districtId: selectedDistrictId ?? '',
            panchayathId: selectedPanchayath,
            ward: wardNumberController.text.trim(),
            address: addressController.text.trim(),
            pin: pinCodeController.text.trim(),
            presentAddress: presentAddressController.text.trim(),
            sex: selectedGender,
            qualification: selectedQualification,
            defectedEye: isBlind ? '0' : '1',
            mobile: widget.number,
            countryCode: widget.countryCode,
          ),
        );
  }
}
