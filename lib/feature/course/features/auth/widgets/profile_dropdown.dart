import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileDropdownWidget extends StatelessWidget {
  final String hint;
  final List<Map<String, dynamic>> data;
  final String valueKey;
  final Function(String?) onChanged;

  const ProfileDropdownWidget({
    super.key,
    required this.hint,
    required this.data,
    required this.onChanged,
    required this.valueKey,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      dropdownColor: Colors.white,
      menuMaxHeight: context.height*0.6,
      decoration: InputDecoration(
        hintText: hint,
        fillColor: Colors.white,
        filled: true,
        hintStyle: const TextStyle(color: Colors.grey, fontSize: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 15,
        ),
      ),
      items:
          data.map((option) {
            return DropdownMenuItem<String>(
              value: option[valueKey].toString(),
              child: Text(option['name']),
            );
          }).toList(),
      onChanged: onChanged,
    );
  }
}
