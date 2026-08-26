import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:government_complaints/controller/home/home_controller.dart';

import '../../../core/constant/app_color.dart';
import '../../../core/constant/app_images.dart';

class LogoRwo extends StatelessWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;

  const LogoRwo({Key? key, required this.scaffoldKey}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    HomeControllerImp controllerImp = Get.put(HomeControllerImp());
    return Padding(
      padding: EdgeInsets.all(10),
      child: Row(
        children: [
          IconButton(
            icon: Icon(Icons.list, color: AppColor.backGroundColor, size: 36),
            onPressed: () {
              scaffoldKey.currentState?.openDrawer();
            },
          ),
          const SizedBox(width: 50),
          Column(
            children: [
              SizedBox(
                width: 120,
                height: 120,
                child: Image.asset(AppImage.logoLogin),
              ),
              Text(
                'Syrian Arab Republic'.tr,
                style: TextStyle(
                  fontWeight: FontWeight.w100,
                  color: AppColor.green,
                ),
              ),
            ],
          ),
          const SizedBox(width: 50),
          InkWell(
            onTap: () {
              controllerImp.goToProfile();
            },
            child: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: AppColor.white,
                borderRadius: BorderRadius.circular(100),
                border: Border.all(color: AppColor.green, width: 2),
              ),
              child: Icon(
                Icons.person,
                size: 36,
                color: AppColor.backGroundColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
