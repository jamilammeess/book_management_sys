import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../controller/complaints/show_complaints_controller.dart';

// استبدل هذا بالرابط الخاص بسيرفرك
const String serverBaseUrl = "https://your-domain.com/";

class FilesSection extends GetView<ShowComplaintsImp> {
  const FilesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ShowComplaintsImp>(
      builder: (controller) {
        return SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: controller.selectedFiles.length,
            itemBuilder: (context, index) {
              final file = controller.selectedFiles[index];
              final String type = file["type"]?.toString().toLowerCase() ?? "";
              final String? rawUrl = file["url"];

              // بناء الرابط الكامل
              final String fullUrl =
                  (rawUrl != null && rawUrl.startsWith('http'))
                  ? rawUrl
                  : "$serverBaseUrl${rawUrl ?? ""}";

              final bool isPdf =
                  type.contains("pdf") ||
                  (fullUrl.toLowerCase().endsWith(".pdf"));

              return InkWell(
                onTap: () => controller.openFileFromComplaint(index),
                child: Container(
                  width: 100,
                  margin: const EdgeInsets.only(right: 12),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey[300]!),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: isPdf
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.picture_as_pdf,
                                color: Colors.red,
                                size: 40,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "PDF #${index + 1}",
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          )
                        : Image.network(
                            fullUrl, // استخدام الرابط الكامل هنا
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                const Icon(
                                  Icons.broken_image,
                                  color: Colors.grey,
                                ),
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return const Center(
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              );
                            },
                          ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
