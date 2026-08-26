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
              // تم تغيير الدالة لتعمل على اختيار الملفات الشامل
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
                      // تغيير النص ليكون أشمل
                      Text('Add attachments (Images, PDF, ...)'.tr),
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
                            const Icon(
                              Icons.add_circle_outline,
                              size: 50,
                              color: Colors.grey,
                            ),
                            const SizedBox(height: 8),
                            Text('Add more'.tr),
                          ],
                        ),
                      ),
                    );
                  }

                  String path = controller.list[index];
                  bool fromNetwork = path.startsWith("http");

                  // فحص هل الملف المختار صورة أم مستند (PDF/Word/etc)
                  bool isImage = [
                    '.jpg',
                    '.jpeg',
                    '.png',
                    '.webp',
                  ].any((ext) => path.toLowerCase().endsWith(ext));

                  return Stack(
                    alignment: Alignment.topRight,
                    children: [
                      Center(
                        child: InkWell(
                          onTap: () {
                            if (isImage) {
                              Get.to(
                                ImagePage(isFile: !fromNetwork, image: path),
                              );
                            } else {
                              // هنا يمكنك إضافة دالة لفتح ملف الـ PDF إذا أردت
                              Get.snackbar(
                                "File".tr,
                                "This is a document file: ${path.split('/').last}"
                                    .tr,
                              );
                            }
                          },
                          child: Container(
                            height: context.height / 5,
                            width: context.width / 2 - 16,
                            clipBehavior: Clip.antiAliasWithSaveLayer,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            // المنطق الجديد للعرض الشامل
                            child: isImage
                                ? (fromNetwork
                                      ? Image.network(path, fit: BoxFit.cover)
                                      : Image.file(
                                          File(path),
                                          fit: BoxFit.cover,
                                        ))
                                : _buildFilePlaceholder(path),
                          ),
                        ),
                      ),
                      // زر الحذف
                      _buildDeleteButton(controller, path),
                    ],
                  );
                },
              ),
            ).paddingOnly(bottom: 16),
    );
  }

  // ودجت فرعية لعرض شكل الملفات غير الصورية (مثل PDF)
  Widget _buildFilePlaceholder(String path) {
    String fileName = path.split('/').last;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.picture_as_pdf, size: 50, color: Colors.redAccent),
        const SizedBox(height: 4),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            fileName,
            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
            maxLines: 2,
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildDeleteButton(AddMultiImageController controller, String path) {
    return InkWell(
      onTap: () => controller.removePath(path),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.9),
          shape: BoxShape.circle,
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
        ),
        child: const Icon(Icons.close, color: Colors.red, size: 18),
      ).paddingOnly(right: 8, top: 8),
    );
  }
}
