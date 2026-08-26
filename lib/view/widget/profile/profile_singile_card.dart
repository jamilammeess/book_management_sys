import 'package:flutter/cupertino.dart';

import '../../../core/constant/app_color.dart';

class SingleProfileCard extends StatelessWidget {
  final String title;
  final String content;
  final IconData icon;

  const SingleProfileCard({
    super.key,
    required this.title,
    required this.content,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColor.backGroundColor,
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20),
            margin: EdgeInsets.symmetric(vertical: 8),
            width: double.infinity,
            height: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: AppColor.white,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(content, style: TextStyle(fontSize: 23)),
                Icon(icon, color: AppColor.backGroundColor),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
