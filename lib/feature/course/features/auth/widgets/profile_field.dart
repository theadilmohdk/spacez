import 'package:flutter/material.dart';

class ProfileFieldWidget extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final TextInputType? keyboard;
  final Widget? suffix;
  final bool isAddress;

  const ProfileFieldWidget({
    super.key,
    required this.label,
    required this.controller,
    this.keyboard,
    this.suffix,
    this.isAddress = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: isAddress ? 2 : 1,
      validator: (value) {
        if (value!.isEmpty) {
          return 'Please enter $label';
        }
        return null;
      },
      keyboardType: keyboard,
      textInputAction: TextInputAction.next,
      controller: controller,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        suffix: suffix,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 10,
        ),
        labelText: label,
        hintStyle: const TextStyle(color: Colors.grey, fontSize: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
