import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/core/provider/user_profile_provider.dart';
import 'package:peace_radio/feature/course/core/service/image_picker_service.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/core/widget/app_app_bar.dart';
import 'package:peace_radio/feature/course/core/widget/loader.dart';
import 'package:peace_radio/feature/course/core/widget/my_button.dart';
import 'package:peace_radio/feature/course/features/auth/repository/auth_repo.dart';
import 'package:peace_radio/feature/course/features/profile/viewmodel/profile_provider.dart';
import 'package:peace_radio/feature/course/features/profile/widget/update_mobile_widget.dart';
import 'package:peace_radio/feature/course/utils/extension/string.dart';
import 'package:peace_radio/feature/course/utils/helper/helper.dart';

class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});

  static const String route = '/edit-profile-screen';

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final emailController = TextEditingController();
  final distSearchController = TextEditingController();
  final panjSearchController = TextEditingController();

  final wardController = TextEditingController();
  final addressController = TextEditingController();
  final presentAddressController = TextEditingController();
  final pinCodeController = TextEditingController();

  final List<String> qualifications = [
    "SSLC ക്ക് താഴെ",
    "SSLC",
    "+2",
    "ITI",
    "Diploma",
    "Degree",
    "PG and Higher",
    "Other",
  ];

  String? selectedQualification;
  String? gender;
  int? selectedDistrict;
  int? selectedPanchayat;

  bool isBlind = false;

  Map<int, String> districtIdMap = {};
  Map<int, int> districtToDistrictIdMap = {};
  Map<int, String> panchayatIdMap = {};

  final formKey = GlobalKey<FormState>();

  File? image;

  Future<void> pickImage() async{
    try{
      // Get.bottomSheet(
      //   SafeArea(
      //     child: Padding(
      //       padding: const EdgeInsets.all(20.0),
      //       child: Column(
      //         mainAxisSize: MainAxisSize.min,
      //         children: [
      //           ListTile(
      //             leading: const Icon(Icons.photo,color: Colors.green,),
      //             title: const Text('Pick from Gallery'),
      //             onTap: () async {
      //               Navigator.pop(context);
                    var file = await ImagePickerService.pickImage();
                    if(file!=null){
                      setState(() => image = file);
                    }
      //             }
      //           ),
      //           ListTile(
      //             leading: const Icon(Icons.delete,color: Colors.red,),
      //             title: const Text('Remove Image'),
      //             onTap: () {
      //               Get.back();
      //             },
      //           ),
      //           const SizedBox(height: 10),
      //         ],
      //       ),
      //     ),
      //   ),
      //   backgroundColor: Colors.white,
      //   shape: const RoundedRectangleBorder(
      //     borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      //   ),
      // );
    }catch(e){
      Helper.showSheet(message: e.toString(),failure: true);
    }
  }

  @override
  void initState() {
    super.initState();
    getDistrict(); // Fetch districts on init
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(userProfileProvider);
    return Scaffold(
      body: Column(
        children: [
          const AppAppBar(title: 'Edit Profile',showBack: true,),
          Expanded(
            child: SingleChildScrollView(
              child: user.when(
                data: (data) {
                  if(nameController.text.isEmpty)nameController.text = data.name ?? "";
                  if(emailController.text.isEmpty)emailController.text = data.email ?? '';
                  if(ageController.text.isEmpty)ageController.text = data.age ?? '';
                  if(addressController.text.isEmpty)addressController.text = data.address ?? '';
                  if(presentAddressController.text.isEmpty)presentAddressController.text = data.presentAddress ?? '';
                  if(wardController.text.isEmpty)wardController.text = data.ward ?? '';
                  if(pinCodeController.text.isEmpty)pinCodeController.text = data.pin ?? '';
                  selectedQualification ??= data.qualification ?? '';
                  gender ??= data.sex ?? '';

                  return Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      spacing: 12,
                      children: [
                        InkWell(
                          onTap: pickImage,
                          child: image != null
                              ? CircleAvatar(
                              radius: 50,
                              backgroundImage: FileImage(image!)
                          )
                              : CircleAvatar(
                            radius: 50,
                            backgroundImage: NetworkImage(
                              data.photoUrl != false
                                  ? data.photoUrl
                                  : 'https://img.freepik.com/free-vector/blue-circle-with-white-user_78370-4707.jpg',
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        field(
                          controller: nameController,
                          label: 'Name',
                          icon: Icons.person,
                          keyboard: TextInputType.text,
                        ),
                        field(
                          controller: ageController,
                          label: 'Age',
                          icon: Icons.eighteen_up_rating_outlined,
                          keyboard: TextInputType.number,
                        ),
                        field(
                          controller: emailController,
                          label: 'Email',
                          icon: Icons.email,
                          keyboard: TextInputType.emailAddress,
                        ),
                        if(data.parentFlag=='Y') field(
                          controller: TextEditingController(text: '${data.mobile}'),
                          label: 'Phone',
                          icon: Icons.phone,
                          keyboard: TextInputType.phone,
                          readOnly: true,
                          suffix: InkWell(
                            onTap: () => updateMobileNumberSheet(data.mobile??''),
                            child: const Text('Change'),
                          ),
                        ),
                        // DropdownButtonFormField(
                        //   value: selectedDistrict,
                        //   dropdownColor: Colors.white,
                        //   items:
                        //       districtIdMap.entries
                        //           .map(
                        //             (e) => DropdownMenuItem(
                        //               value: e.key,
                        //               child: Text(e.value),
                        //             ),
                        //           )
                        //           .toList(),
                        //   onChanged: (value) {
                        //     setState(() {
                        //       selectedDistrict = value;
                        //       selectedPanchayat = null;
                        //     });
                        //     if (value != null) {
                        //       int districtIdForAPI = districtToDistrictIdMap[value]!;
                        //       getPanchayaths(districtIdForAPI.toString());
                        //     }
                        //   },
                        //   decoration: const InputDecoration(
                        //     prefixIcon: Icon(Icons.location_city),
                        //     contentPadding: EdgeInsets.all(12),
                        //     border: OutlineInputBorder(),
                        //     labelText: 'District',
                        //   ),
                        // ),
                        if(data.parentFlag=='Y') DropdownMenu(
                          initialSelection: selectedDistrict,
                          controller: distSearchController,
                          enableSearch: false,
                          enableFilter: true,
                          width: double.maxFinite,
                          leadingIcon: const Icon(Icons.location_city),
                          requestFocusOnTap: true,
                          label: const Text('District'),
                          menuHeight: MediaQuery.sizeOf(context).height*0.4,
                          menuStyle: const MenuStyle(
                              backgroundColor: WidgetStatePropertyAll(Colors.white)
                          ),
                          inputDecorationTheme: const InputDecorationTheme(
                              contentPadding: EdgeInsets.all(12),
                              border: OutlineInputBorder()
                          ),
                          dropdownMenuEntries: districtIdMap.entries
                              .map((entry) => DropdownMenuEntry(
                            value: entry.key,
                            label:entry.value,
                          ),
                          ).toList(),
                          onSelected: (value) {
                            setState(() {
                              selectedDistrict = value;
                              selectedPanchayat = null;
                            });
                            if (value != null) {
                              int districtIdForAPI = districtToDistrictIdMap[value]!;
                              getPanchayaths(districtIdForAPI.toString());
                            }
                          },
                        ),
                        if(data.parentFlag=='Y') DropdownMenu(
                          initialSelection: selectedPanchayat,
                          controller: panjSearchController,
                          enableSearch: false,
                          enableFilter: true,
                          width: double.maxFinite,
                          leadingIcon: const Icon(Icons.apartment),
                          requestFocusOnTap: true,
                          label: const Text('Panchayath'),
                          menuHeight: MediaQuery.sizeOf(context).height*0.4,
                          menuStyle: const MenuStyle(
                              backgroundColor: WidgetStatePropertyAll(Colors.white)
                          ),
                          inputDecorationTheme: const InputDecorationTheme(
                              contentPadding: EdgeInsets.all(12),
                              border: OutlineInputBorder()
                          ),
                          dropdownMenuEntries: panchayatIdMap.entries
                              .map((entry) => DropdownMenuEntry(
                            value: entry.key,
                            label:entry.value,
                          ),
                          ).toList(),
                          onSelected: (value) {
                            setState(() {
                              selectedPanchayat = value;
                            });
                          },
                        ),
                        if(data.parentFlag=='Y') field(
                          controller: wardController,
                          label: 'Ward',
                          icon: Icons.home_outlined,
                          keyboard: TextInputType.number,
                        ),
                        if(data.parentFlag=='Y') field(
                          controller: addressController,
                          label: 'Address',
                          icon: CupertinoIcons.location,
                          keyboard: TextInputType.text,
                        ),
                        if(data.parentFlag=='Y') field(
                          controller: presentAddressController,
                          label: 'Present Address',
                          icon: Icons.location_searching,
                          keyboard: TextInputType.text,
                        ),
                        if(data.parentFlag=='Y') field(
                          controller: pinCodeController,
                          label: 'Pin',
                          icon: Icons.pin,
                          keyboard: TextInputType.number,
                        ),
                        DropdownButtonFormField(
                          value: selectedQualification,
                          dropdownColor: Colors.white,
                          items:
                          qualifications
                              .map(
                                (e) => DropdownMenuItem(value: e, child: Text(e)),
                          )
                              .toList(),
                          onChanged: (value) {
                            setState(() {
                              selectedQualification = value;
                            });
                          },
                          decoration: const InputDecoration(
                            prefixIcon: Icon(Icons.school),
                            contentPadding: EdgeInsets.all(12),
                            border: OutlineInputBorder(),
                            labelText: 'Qualification',
                          ),
                        ),
                        DropdownButtonFormField(
                          value: gender,
                          dropdownColor: Colors.white,
                          items:
                          ['male', 'female']
                              .map(
                                (e) => DropdownMenuItem(
                              value: e,
                              child: Text(e.capitalizeFist()),
                            ),
                          )
                              .toList(),
                          onChanged: (value) {
                            setState(() {
                              gender = value;
                            });
                          },
                          decoration: const InputDecoration(
                            prefixIcon: Icon(Icons.male),
                            contentPadding: EdgeInsets.all(12),
                            border: OutlineInputBorder(),
                            labelText: 'Gender',
                          ),
                        ),
                        CheckboxListTile(
                          value: isBlind,
                          onChanged: (value) {
                            setState(() {
                              isBlind = !isBlind;
                            });
                          },
                          title: const Text('Are you blind?'),
                        ),
                        const SizedBox(height: 10),
                        MyButton(
                          onTap: () async {
                            FocusScope.of(context).unfocus();
                            await ref.read(memberNotifierProvider.notifier).updateUserProfile({
                              'name': nameController.text,
                              'age': int.tryParse(ageController.text),
                              'sex': gender,
                              'email': emailController.text,
                              'qualification': selectedQualification,
                              'defect_eye': isBlind ? 1 : 0,
                              'photo': image,
                              'district_id': selectedDistrict,
                              'panchayat_id': selectedPanchayat,
                              'ward': wardController.text.isNotEmpty
                                  ? int.tryParse(wardController.text)
                                  : null,
                              'pin': pinCodeController.text.isNotEmpty
                                  ? int.tryParse(pinCodeController.text)
                                  : null,
                              'address': addressController.text,
                              'present_address': presentAddressController.text,
                            });
                          },
                          label: 'Update Profile',
                        ),
                      ],
                    ),
                  );
                },
                error:
                    (error, stackTrace) => const Center(
                  child: Text(
                    'User data not found\nor\nUser data corrupted',
                    textAlign: TextAlign.center,
                  ),
                ),
                loading: () => const Loader(),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget field({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    Widget? suffix,
    bool isRequired = true,
    VoidCallback? onTap,
    bool readOnly = false,
    required TextInputType keyboard,
  }) {
    return TextFormField(
      readOnly: readOnly,
      keyboardType: keyboard,
      onTap: onTap,
      validator:
          isRequired
              ? (value) {
                return value!.isEmpty ? 'Please enter $label' : null;
              }
              : null,
      controller: controller,
      decoration: InputDecoration(
        prefixIcon: Icon(icon),
        suffix: suffix,
        contentPadding: const EdgeInsets.all(12),
        border: const OutlineInputBorder(),
        labelText: label,
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.primary),
        ),
      ),
    );
  }

  /*void getDistrict() async {
    final district = await ref.read(authRepositoryProvider).fetchDistricts();
    if (district.isSuccess && district.data != null) {
      setState(() {
        districtIdMap.clear();
        for (var e in district.data!) {
          districtIdMap[e['district_id']] = e['name'];
        }
      });

      final user = ref.read(userProfileProvider);
      if (user.value != null && user.value!.districtId != null) {
        selectedDistrict = user.value!.districtId;
        getPanchayaths(selectedDistrict.toString()).then((value) {
          setState(() {
            selectedPanchayat = user.value!.panchayatId;
          });
        });
      } else {
        selectedDistrict = null;
      }
    } else {
      setState(() {
        districtIdMap.clear();
        selectedDistrict = null;
      });
    }
  }*/
  void getDistrict() async {
    final district = await ref.read(authRepositoryProvider).fetchDistricts();
    if (district.isSuccess && district.data != null) {
      setState(() {
        districtIdMap.clear();
        districtToDistrictIdMap.clear();

        for (var e in district.data!) {
          // Use 'id' as the key for dropdown (unique identifier)
          districtIdMap[e['id']] = e['name'];
          // Store the mapping between id and district_id for API calls
          districtToDistrictIdMap[e['id']] = e['district_id'];
        }
      });

      final user = ref.read(userProfileProvider);
      if (user.value != null && user.value!.districtId != null) {
        // Find the district entry that matches the user's district_id
        int? matchingDistrictId;
        for (var entry in districtIdMap.entries) {
          if (entry.key == user.value!.districtId) {
            matchingDistrictId = entry.key;
            break; // Take the first match if multiple districts have same district_id
          }
        }

        selectedDistrict = matchingDistrictId;

        if (selectedDistrict != null) {
          // Use the district_id for API call
          getPanchayaths(districtToDistrictIdMap[selectedDistrict].toString()).then((value) {
            setState(() {
              selectedPanchayat = user.value!.panchayatId;
            });
          });
        }
      } else {
        selectedDistrict = null;
      }
    } else {
      setState(() {
        districtIdMap.clear();
        districtToDistrictIdMap.clear();
        selectedDistrict = null;
      });
    }
  }


  Future<Map<int, String>?> getPanchayaths(String districtId) async {
    final response = await ref
        .read(authRepositoryProvider)
        .fetchPanchayath(districtId);
    if (response.isSuccess && response.data != null) {
      setState(() {
        selectedPanchayat = null;
        panjSearchController.clear();
        panchayatIdMap.clear();
        for (var e in response.data!) {
          panchayatIdMap[e['id']] = e['name'];
        }
        // selectedPanchayat = panchayatIdMap.entries.first.key;
      });
      return panchayatIdMap;
    } else {
      setState(() {
        panchayatIdMap.clear();
        selectedPanchayat = null;
      });
    }
    return null;
  }

  void updateMobileNumberSheet(String mobile) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: const UpdateMobileWidget()
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    emailController.dispose();
    wardController.dispose();
    addressController.dispose();
    presentAddressController.dispose();
    pinCodeController.dispose();
    distSearchController.dispose();
    panjSearchController.dispose();
    super.dispose();
  }
}
