import 'package:flutter/material.dart';

import '../../../../core/constant/app_color.dart';

class ComplaintsTextFormWidget extends StatelessWidget {
  const ComplaintsTextFormWidget({
    super.key,
    required this.textForm,
    required this.icon,
    required this.hint,
    required this.keyboardType,
    required this.invisible,
    required this.myController,
    // required this.valid,
  });

  final String textForm;
  final IconData icon;
  final String hint;
  final TextInputType keyboardType;
  final bool invisible;
  final TextEditingController myController;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: TextFormField(
        controller: myController,
        obscureText: invisible,
        keyboardType: keyboardType,
        cursorColor: AppColor.backGroundColor,
        style: const TextStyle(color: AppColor.title),
        decoration: InputDecoration(
          floatingLabelBehavior: FloatingLabelBehavior.always,
          contentPadding: EdgeInsets.symmetric(vertical: 5, horizontal: 30),
          errorStyle: const TextStyle(fontSize: 12),
          // fillColor: AppColor.black,
          suffixIcon: Icon(icon, color: AppColor.backGroundColor),
          label: Text(textForm),
          labelStyle: TextStyle(
            color: AppColor.backGroundColor,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
          hintText: hint,
          hintStyle: TextStyle(color: AppColor.backGroundColor),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              width: 10,
              color: AppColor.white,
              style: BorderStyle.solid,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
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
