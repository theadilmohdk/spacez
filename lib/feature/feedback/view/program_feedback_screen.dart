import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:peace_radio/common/helper/helper.dart';
import 'package:peace_radio/common/widget/button.dart';
import 'package:peace_radio/core/extension/context.dart';
import 'package:peace_radio/core/service/app_service.dart';
import 'package:peace_radio/core/theme/app_colors.dart';
import 'package:peace_radio/data/local/base_user_storage.dart';
import 'package:peace_radio/feature/feedback/widget/app_feedback_recording_bottom_sheet.dart';

class ProgramFeedbackScreen extends StatefulWidget {
  const ProgramFeedbackScreen({super.key});

  @override
  State<ProgramFeedbackScreen> createState() => _ProgramFeedbackScreenState();
}

class _ProgramFeedbackScreenState extends State<ProgramFeedbackScreen> {
  final TextEditingController _messageController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _programController = TextEditingController();

  Map<String, dynamic>? _user;

  String _selectedCountry = "IN";
  bool _isAnonymous = false;
  List<File> _images = [];
  File? _audioFile;

  @override
  void initState() {
    _loadUser();
    super.initState();
  }

  Future<void> _loadUser() async {
    final user = await BaseUserStorage.load();
    if (user != null) {
      setState(() {
        _user = user;
        _nameController.text = user['name'];
        _phoneController.text = user['phone'];
        _addressController.text = user['address'];
      });
    }
  }

  @override
  void dispose() {
    _messageController.dispose();
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _programController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          spacing: 10,
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    readOnly: _user != null,
                    controller: _nameController,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.account_circle_rounded),
                      labelText: 'Name',
                    ),
                  ),
                ),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    spacing: 10,
                    children: [
                      const Flexible(child: Text('Send as Anonymous')),
                      GestureDetector(
                        onTap: () {
                          _nameController.clear();
                          _nameController.text = 'Anonymous';
                          setState(() {
                            _isAnonymous = !_isAnonymous;
                          });
                        },
                        child: Container(
                          height: 20,
                          width: 20,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.black87),
                            color: _isAnonymous
                                ? AppColors.secondary
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(2),
                          ),
                          child: _isAnonymous
                              ? const Icon(
                                  Icons.check,
                                  color: Colors.white,
                                  size: 18,
                                )
                              : const SizedBox.shrink(),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            TextField(
              readOnly: _user != null,
              controller: _addressController,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.mail),
                labelText: 'Address',
              ),
            ),
            IntlPhoneField(
              readOnly: _user != null,
              controller: _phoneController,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.call),
                labelText: 'Phone',
              ),
              initialCountryCode: _selectedCountry,
              onCountryChanged: (value) {
                _selectedCountry = value.name;
              },
            ),
            TextField(
              readOnly: true,
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => _ProgramListDialog(
                    onProgramSelected: (value) {
                      _programController.text = value;
                    },
                  ),
                );
              },
              controller: _programController,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.library_books_outlined),
                labelText: 'Program',
              ),
            ),
            TextField(
              maxLines: 3,
              controller: _addressController,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.feedback),
                labelText: 'Feedback',
                suffixIcon: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      onPressed: () async {
                        final filePath = await showModalBottomSheet<String>(
                          context: context,
                          backgroundColor: Colors.white,
                          isScrollControlled: true,
                          builder: (context) {
                            return const AppFeedbackRecordingBottomSheet();
                          },
                        );

                        if (filePath != null) {
                          debugPrint("Recorded audio file: $filePath");
                          setState(() {
                            _audioFile = File(filePath);
                          });
                        }
                      },
                      icon: const Icon(Icons.mic),
                    ),

                    IconButton(
                      onPressed: _showImagePicker,
                      icon: const Icon(Icons.image),
                    ),
                  ],
                ),
              ),
            ),
            if (_audioFile != null)
              ListTile(
                leading: const Icon(Icons.mic),
                title: Text(_audioFile!.path.split('/').last),
                trailing: IconButton(
                  onPressed: () {
                    setState(() {
                      _audioFile = null;
                    });
                  },
                  icon: const Icon(Icons.delete),
                ),
              ),
            if (_images.isNotEmpty)
              Wrap(
                children: List.generate(_images.length, (index) {
                  return Container(
                    height: 100,
                    width: 100,
                    alignment: Alignment.topRight,
                    margin: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: FileImage(_images[index]),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: IconButton(
                      onPressed: () {
                        setState(() {
                          _images.removeAt(index);
                        });
                      },
                      icon: const Icon(Icons.delete, color: Colors.red),
                    ),
                  );
                }),
              ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: AppButton(
            onPressed: () {
              FocusScope.of(context).unfocus();
              BaseUserStorage.save({
                'name': _nameController.text.trim(),
                'phone': _phoneController.text.trim(),
                'address': _addressController.text.trim(),
              });
            },
            label: 'Submit',
          ),
        ),
      ),
    );
  }

  void _showImagePicker() {
    Helper.bottomSheet(
      context: context,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,

        children: [
          IconButton(
            onPressed: () async {
              Navigator.pop(context);
              final image = await AppService.pickImage(ImageSource.camera);
              if (image != null) {
                setState(() {
                  _images.add(image);
                });
              }
            },
            icon: const Icon(Icons.camera, size: 50),
          ),
          const SizedBox(height: 50, child: VerticalDivider()),
          IconButton(
            onPressed: () async {
              Navigator.pop(context);
              final images = await AppService.pickMultipleImage();
              if (images.isNotEmpty) {
                setState(() {
                  _images.addAll(images);
                });
              }
            },
            icon: const Icon(Icons.image, size: 50),
          ),
        ],
      ),
    );
  }
}

class _ProgramListDialog extends StatefulWidget {
  final Function(String value) onProgramSelected;

  const _ProgramListDialog({required this.onProgramSelected});

  @override
  State<_ProgramListDialog> createState() => _ProgramListDialogState();
}

class _ProgramListDialogState extends State<_ProgramListDialog> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          spacing: 12,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Choose Program', style: context.textTheme.titleLarge),
            TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                labelText: 'Search',
              ),
            ),

            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(20, (index) {
                    return GestureDetector(
                      onTap: () {
                        widget.onProgramSelected(
                          '${index + 1}. SUPPORT PEACE RADIO',
                        );
                        Navigator.pop(context);
                      },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${index + 1}. SUPPORT PEACE RADIO',
                            style: const TextStyle(fontSize: 16),
                          ),
                          const Divider(),
                        ],
                      ),
                    );
                  }),
                ),
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Ok'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
