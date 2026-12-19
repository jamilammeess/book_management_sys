import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

// import '../../../core/constant/app_color.dart';

class CostemLogin extends StatelessWidget {
  final String text;
  final void Function()? onPressed;
  const CostemLogin({Key? key, required this.text, required this.onPressed})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(50), // مهم لتأثير الضغط
      child: Container(
        width: 150, // قطر الدائرة
        height: 150,
        decoration: BoxDecoration(
          color: Color(0xff313131), // لون الزر
          shape: BoxShape.circle, // يجعل الحاوية دائرية
        ),
        alignment: Alignment.center,
        child: Center(
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
