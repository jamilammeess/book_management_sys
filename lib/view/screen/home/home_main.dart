import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:government_complaints/controller/home/home_controller.dart';
import 'package:government_complaints/view/widget/home/card.dart';

import '../../../../core/constant/app_color.dart';
import '../../widget/home/logo_rwo.dart';

class HomeMainContentPage extends StatelessWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;

  const HomeMainContentPage(this.scaffoldKey, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    HomeControllerImp controller = Get.put(HomeControllerImp());
    return // في ملف HomeScreen.dart
    GetBuilder<HomeControllerImp>(
      builder: (controller) => Scaffold(
        backgroundColor: AppColor.backGroundColor2,
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LogoRwo(scaffoldKey: scaffoldKey),
              const SizedBox(height: 100),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  'hello _ jamil',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: AppColor.backGroundColor,
                  ),
                ),
              ),
              SizedBox(height: 50),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    HomeCard(
                      text: 'Notes'.tr,
                      icon: Icons.speaker_notes,
                      onTap: () {
                        controller.goToNotesPage();
                      },
                    ),
                    HomeCard(
                      text: 'complaints'.tr,
                      icon: Icons.list_alt,
                      onTap: () {
                        controller.goToShowComplaints();
                      },
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    HomeCard(
                      text: 'Notification'.tr,
                      icon: Icons.notifications_active,
                      onTap: () {
                        controller.goToNotificationPage();
                      },
                    ),
                    HomeCard(
                      text: 'add complaints'.tr,
                      icon: Icons.playlist_add,
                      onTap: () {
                        controller.goToAddComplaints();
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
