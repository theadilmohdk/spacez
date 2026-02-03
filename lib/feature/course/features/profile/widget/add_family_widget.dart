import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/core/widget/my_button.dart';
import 'package:peace_radio/feature/course/features/profile/model/family_model.dart';
import 'package:peace_radio/feature/course/features/profile/viewmodel/profile_provider.dart';
import 'package:peace_radio/feature/course/utils/extension/string.dart';
import 'package:peace_radio/feature/course/utils/helper/date_formater.dart';
import 'package:peace_radio/feature/course/utils/helper/date_text_formatter.dart';
import 'package:peace_radio/feature/course/utils/helper/helper.dart';

class AddFamilyWidget extends StatefulWidget {
  final int? id;
  final bool isEdit;
  final FamilyMemberModel? family;

  const AddFamilyWidget({super.key, this.isEdit = false, this.family, this.id});

  @override
  State<AddFamilyWidget> createState() => _AddFamilyWidgetState();
}

class _AddFamilyWidgetState extends State<AddFamilyWidget> {
  @override
  void initState() {
    editValues();
    super.initState();
  }

  editValues() {
    _nameController.text = widget.family?.name ?? '';
    _ageController.text = widget.family?.age ?? '';
    isBlind = widget.family?.defectEye == 1;
    _dobController.text =
        widget.family?.dob != null
            ? defaultDateFormat(widget.family!.dob!)
            : '';
    _emailController.text = widget.family?.email ?? '';
    dob = widget.family?.dob;
    selectedQualification = qualifications.contains(widget.family?.qualification)
        ? widget.family?.qualification
        : null;

    sex = (widget.family?.sex == 'male' || widget.family?.sex == 'female')
        ? widget.family?.sex
        : null;


    setState(() {});
  }

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  List<String> qualifications = [
    "SSLC ക്ക് താഴെ",
    "SSLC",
    "+2",
    "ITI",
    "Diploma",
    "Degree",
    "PG and Higher",
    "Other",
  ];

  bool isBlind = false;
  String? selectedQualification;
  String? sex;
  DateTime? dob;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        spacing: 12,
        children: [
          Text(
            widget.isEdit ? 'Edit Family Member' : 'Add Family Member',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          field(
            controller: _nameController,
            label: 'Name',
            keyboard: TextInputType.name,
          ),
          field(
            controller: _ageController,
            label: 'Age',
            keyboard: TextInputType.number,
          ),
          SwitchListTile.adaptive(
            value: isBlind,
            onChanged: (value) {
              setState(() {
                isBlind = value;
              });
            },
            title: const Text('Are yor blind?'),
          ),
          DropdownButtonFormField(
            dropdownColor: Colors.white,
            value: qualifications.contains(selectedQualification) ? selectedQualification : null,
            decoration: const InputDecoration(
              contentPadding: EdgeInsets.all(12),
              border: OutlineInputBorder(),
              labelText: 'Qualification',
            ),
            items:
                qualifications
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
            onChanged: selectQualification,
          ),
          TextField(
            controller: _dobController,
            decoration: const InputDecoration(
              contentPadding: EdgeInsets.all(12),
              border: OutlineInputBorder(),
              labelText: 'Date of Birth',
              hintText : 'DD/MM/YYYY'
              // suffixIcon: IconButton(
              //   onPressed: () async {
              //     var date = await showDatePicker(
              //       context: context,
              //       firstDate: DateTime(1950),
              //       lastDate: DateTime.now(),
              //       locale: const Locale('en', 'GB'),
              //     );
              //     if (date != null) {
              //       _dobController.text = defaultDateFormat(date);
              //       setState(() {
              //         dob = date;
              //       });
              //     }
              //   },
              //   icon: const Icon(Icons.calendar_month),
              // )
            ),
            inputFormatters: [DateTextFormatter()],
            keyboardType: TextInputType.datetime,
          ),
          field(
            controller: _emailController,
            label: 'Email',
            keyboard: TextInputType.emailAddress,
            isRequired: false,
          ),
          DropdownButtonFormField(
            dropdownColor: Colors.white,
            value: (sex == 'male' || sex == 'female') ? sex : null,
            validator: (value) {
              return value!.isEmpty ? 'Please select Gender' : null;
            },
            decoration: const InputDecoration(
              contentPadding: EdgeInsets.all(12),
              border: OutlineInputBorder(),
              labelText: 'Gender',
            ),
            items:
                ['male', 'female']
                    .map(
                      (e) => DropdownMenuItem(
                        value: e,
                        child: Text(e.capitalizeFist()),
                      ),
                    )
                    .toList(),
            onChanged: selectGender,
          ),
          Consumer(
            builder: (context, ref, child) {
              return MyButton(
                onTap: () async {
                  if (formKey.currentState!.validate()) {
                    try {
                      widget.isEdit
                        ? await ref
                            .read(memberNotifierProvider.notifier)
                            .updateMember(
                              FamilyMemberModel(
                                id: widget.id,
                                name: _nameController.text.trim(),
                                age: _ageController.text.trim(),
                                defectEye: isBlind ? 1 : 0,
                                qualification: selectedQualification,
                                dob: dob,
                                email: _emailController.text.trim(),
                                sex: sex,
                              ),
                            )
                        : await ref
                            .read(memberNotifierProvider.notifier)
                            .addMember(
                              FamilyMemberModel(
                                name: _nameController.text.trim(),
                                age: _ageController.text.trim(),
                                defectEye: isBlind ? 1 : 0,
                                qualification: selectedQualification,
                                dob: dob,
                                email: _emailController.text.trim(),
                                sex: sex,
                              ),
                            );
                    clearData();
                    Navigator.pop(context);
                    } catch (e) {
                      Helper.showSheet(message: e.toString(),failure: true);
                    }
                  }
                },
                label: widget.isEdit ? 'Update' : 'Save',
              );
            },
          ),
        ],
      ),
    );
  }

  void selectQualification(String? value) {
    setState(() {
      selectedQualification = value!;
    });
  }

  void selectGender(String? value) {
    setState(() {
      sex = value!;
    });
  }

  Widget field({
    required TextEditingController controller,
    required String label,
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
        contentPadding: const EdgeInsets.all(12),
        border: const OutlineInputBorder(),
        labelText: label,
      ),
    );
  }

  clearData() {
    dob = null;
    sex = null;
    selectedQualification = null;
    _nameController.clear();
    _ageController.clear();
    _dobController.clear();
    _emailController.clear();
  }


  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _dobController.dispose();
    _emailController.dispose();
    super.dispose();
  }
}
