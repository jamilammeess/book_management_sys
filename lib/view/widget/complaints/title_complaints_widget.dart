import 'package:flutter/cupertino.dart';

import '../../../core/constant/app_color.dart';

class TitleOfServices extends StatelessWidget {
  final String title;

  const TitleOfServices({Key? key, required this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(color: AppColor.backGroundColor, width: 3),
        borderRadius: BorderRadius.circular(20),
      ),
      margin: const EdgeInsets.all(5),
      child: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 24,
          color: AppColor.backGroundColor,
        ),
      ),
    );
  }
}
