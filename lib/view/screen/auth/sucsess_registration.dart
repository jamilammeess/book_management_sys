import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constant/app_color.dart';
import '../../widget/auth/costem_login_butten.dart';

class SucsessRegistration extends StatelessWidget {
  const SucsessRegistration({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColor.backGroundColor,
        body: Center(
          child: Column(
            children: [
              const SizedBox(height: 20),
              Container(
                width: 30,
                height: 6,
                decoration: BoxDecoration(
                  color: AppColor.chosenButten,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              const Padding(padding: EdgeInsets.all(30)),
              Text(
                "welcome ".tr,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 40,
                  color: AppColor.chosenText,
                ),
              ),
              const SizedBox(height: 60),
              CostemLogin(
                text: '     Next      '.tr,
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
