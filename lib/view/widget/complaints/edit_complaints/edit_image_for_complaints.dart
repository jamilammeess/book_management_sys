import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:government_complaints/core/constant/app_images.dart';

import '../../../../controller/add_multi_image_controller.dart';
import '../../../screen/complaints/image_page.dart';

class AddMultiImageWidget extends StatelessWidget {
  const AddMultiImageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddMultiImageController>(
      builder: (controller) => controller.length == 0
          ? InkWell(
              onTap: () => controller.pickFiles(),
              child: SizedBox(
                height: context.height / 5,
                width: double.infinity,
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(AppImage.logoLogin, height: 54),
                      const SizedBox(height: 8),
                      Text('Add images'.tr),
                    ],
                  ),
                ),
              ),
            )
          : SizedBox(
              height:
                  ((context.height / 5) *
                      ((controller.length ~/ 2) +
                          (controller.length.isOdd ? 1 : 0))) +
                  (controller.length.isOdd ? 0 : (context.height / 5)),
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                itemCount: controller.length + 1,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                ),
                itemBuilder: (context, index) {
                  if (index == controller.length) {
                    return Center(
                      child: InkWell(
                        onTap: () => controller.pickFiles(),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset(AppImage.logoLogin, height: 54),
                            const SizedBox(height: 8),
                            Text('Add images'.tr),
                          ],
                        ),
                      ),
                    );
                  }

                  bool fromNetwork = controller.list[index].startsWith("http");
                  return Stack(
                    alignment: Alignment.topRight,
                    children: [
                      Center(
                        child: InkWell(
                          onTap: () => Get.to(
                            ImagePage(
                              isFile: !fromNetwork,
                              image: controller.list[index],
                            ),
                          ),
                          child: Container(
                            height: context.height / 5,
                            width: context.width / 2 - 16,
                            clipBehavior: Clip.antiAliasWithSaveLayer,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: fromNetwork
                                ? Image.network(
                                    controller.list[index],
                                    fit: BoxFit.cover,
                                  )
                                : Image.file(
                                    File(controller.list[index]),
                                    fit: BoxFit.cover,
                                  ),
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          controller.removePath(controller.list[index]);
                        },
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Icon(
                            Icons.delete_rounded,
                            color: Colors.red,
                            size: 20,
                          ),
                        ).paddingOnly(right: 8, top: 8),
                      ),
                    ],
                  );
                },
              ),
            ).paddingOnly(bottom: 16),
    );
  }
}
