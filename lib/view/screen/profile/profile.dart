import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:government_complaints/controller/auth_controller/login_controller.dart';
import 'package:government_complaints/core/constant/app_images.dart';

import '../../../core/constant/app_color.dart';
import '../../widget/profile/profile_singile_card.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    LoginControllerImp controller = Get.put(LoginControllerImp());
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.backGroundColor2,
        title: Text("profile"),
        centerTitle: true,
      ),
      backgroundColor: AppColor.backGroundColor2,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                height: 300,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: AppColor.backGroundColor2)],
                  color: AppColor.white,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Container(
                          width: 140,
                          height: 200,
                          decoration: BoxDecoration(
                            color: AppColor.backGroundColor,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Image.asset(AppImage.profilePhoto),
                        ),
                        Text(
                          'jamil',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      spacing: 8,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 140,
                          child: Text(
                            "this page contains some information about you   You can read it ",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        Text(
                          "verified",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: AppColor.green,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 50),
              SingleProfileCard(
                title: 'First Name:',
                content: 'jamil',
                icon: (Icons.person),
              ),
              SingleProfileCard(
                title: 'Last Name:',
                content: 'Ameess',
                icon: (Icons.person),
              ),
              SingleProfileCard(
                title: 'phone number:',
                content: '+963940015220',
                icon: (Icons.phone_android),
              ),
              SingleProfileCard(
                title: 'National Number:',
                content: '12011123123',
                icon: (Icons.person_pin_outlined),
              ),
              SingleProfileCard(
                title: 'Email',
                content: 'jamillameess@gmail.com',
                icon: (Icons.email_outlined),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
