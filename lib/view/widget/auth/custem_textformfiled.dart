import 'package:flutter/material.dart';

import '../../../core/constant/app_color.dart';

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
        cursorColor: AppColor.butten,
        style: TextStyle(color: AppColor.white),
        decoration: InputDecoration(
          floatingLabelBehavior: FloatingLabelBehavior.always,
          contentPadding: EdgeInsets.symmetric(vertical: 5, horizontal: 30),
          errorStyle: const TextStyle(fontSize: 12),
          // fillColor: AppColor.black,
          suffixIcon: Icon(icon, color: AppColor.white),
          label: Text(textForm),
          labelStyle: TextStyle(
            color: AppColor.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
          hintText: hint,
          hintStyle: TextStyle(color: AppColor.white),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
              width: 10,
              color: AppColor.white,
              style: BorderStyle.solid,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
              width: 2,
              color: AppColor.white,
              style: BorderStyle.solid,
            ),
          ),
        ),
      ),
    );
  }
}
