import 'package:flutter/material.dart';

class CustomDropdown extends StatelessWidget {
  final String labelText;
  final List<String> items;
  final String? selectedValue;
  final double fontSize;
  final ValueChanged<String?> onChanged;
  final String? hint;
  final FormFieldValidator<String>? validator;

  const CustomDropdown({
    super.key,
    required this.labelText,
    required this.items,
    this.selectedValue,
    this.fontSize = 14.0,
    required this.onChanged,
    this.hint,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
        labelText: labelText,
        border: const OutlineInputBorder(),
        labelStyle: TextStyle(fontSize: fontSize),
        contentPadding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
      ),
      initialValue: selectedValue,
      items: items.map((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(value, style: TextStyle(fontSize: fontSize)),
        );
      }).toList(),
      onChanged: onChanged,
      validator: validator,
    );
  }
}
