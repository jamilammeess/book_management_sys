import 'package:flutter/material.dart';

import '../../../core/constant/library_theme.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    Key? key,
    required this.textForm,
    required this.icon,
    required this.hint,
    required this.keyboardType,
    required this.invisible,
    required this.myController,
    required this.valid,
    // required this.valid,
  }) : super(key: key);

  final String textForm;
  final IconData icon;
  final String hint;
  final TextInputType keyboardType;
  final bool invisible;
  final TextEditingController myController;
  final String? Function(String?) valid;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: TextFormField(
        validator: valid,
        controller: myController,
        obscureText: invisible,
        keyboardType: keyboardType,
        cursorColor: LibraryTheme.blue,
        style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color),
        decoration: InputDecoration(
          floatingLabelBehavior: FloatingLabelBehavior.always,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 16,
            horizontal: 16,
          ),
          errorStyle: const TextStyle(fontSize: 12),
          prefixIcon: Icon(icon, color: LibraryTheme.blue),
          labelText: textForm,
          labelStyle: const TextStyle(
            color: LibraryTheme.muted,
            fontWeight: FontWeight.w700,
            fontSize: 14,
          ),
          hintText: hint,
        ),
      ),
    );
  }
}
