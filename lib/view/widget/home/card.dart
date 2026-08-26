import 'package:flutter/material.dart';

import '../../../core/constant/app_color.dart';

class HomeCard extends StatelessWidget {
  final String text;
  final IconData icon;
  final Function onTap;

  const HomeCard({
    Key? key,
    required this.text,
    required this.icon,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onTap();
      },
      child: Container(
        padding: EdgeInsets.all(0.8),
        margin: EdgeInsets.all(8),
        width: 140,
        height: 180,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white70.withOpacity(0.4), // ← 50% شفافية
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: AppColor.backGroundColor, size: 62),
            const SizedBox(height: 10),
            Text(
              text,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: AppColor.backGroundColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
