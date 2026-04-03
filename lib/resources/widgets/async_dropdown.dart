import 'package:flutter/material.dart';

class AsyncDropdown extends StatelessWidget {
  final Future<List<dynamic>> future;
  final String Function(dynamic) itemValueBuilder;
  final String hint;
  final void Function(String?)? onChanged;
  final String? labelText;
  final double fontSize;
  const AsyncDropdown({
    super.key,
    required this.future,
    required this.itemValueBuilder,
    this.hint = 'Select an option',
    this.onChanged,
    this.labelText,
    this.fontSize = 14.0,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<dynamic>>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const CircularProgressIndicator();
        } else if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        } else {
          final items = snapshot.data ?? [];
          return DropdownButtonFormField<String>(
            decoration: InputDecoration(
              labelText: labelText,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
              labelStyle: TextStyle(fontSize: fontSize),
              contentPadding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
            ),
            items: items.map((item) {
              final itemValue = itemValueBuilder(item);
              return DropdownMenuItem<String>(
                value: itemValue,
                child: Text(itemValue),
              );
            }).toList(),
            onChanged: onChanged,
            hint: Text(hint),
          );
        }
      },
    );
  }
}
