import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/constant/app_color.dart';
import '../../../controller/complaints/show_complaints_controller.dart';
import '../../../core/class/statuse_request.dart';
import '../../widget/complaints/show_complaints/fileSection.dart';
import '../../widget/complaints/show_complaints/notes_section.dart';
import '../../widget/complaints/show_complaints/row_complaints_details_widget.dart';

class ShowComplaintsPage extends StatelessWidget {
  const ShowComplaintsPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ShowComplaintsImp());

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: AppColor.backGroundColor2,
          elevation: 0,
          title: Text(
            "My Complaints".tr,
            style: TextStyle(
              color: AppColor.backGroundColor,
              fontWeight: FontWeight.bold,
            ),
          ),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
            onPressed: () => Get.back(),
          ),
        ),
        backgroundColor: AppColor.backGroundColor2,
        body: GetBuilder<ShowComplaintsImp>(
          builder: (controller) {
            if (controller.statusRequest == StatusRequest.loading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (controller.allComplaintsForCitizen.isEmpty) {
              return _buildEmptyState();
            }

            return ListView.builder(
              padding: const EdgeInsets.only(top: 10, bottom: 20),
              itemCount: controller.allComplaintsForCitizen.length,
              itemBuilder: (context, index) {
                final complaint = controller.allComplaintsForCitizen[index];
                return _buildComplaintCard(complaint);
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Container(
        margin: const EdgeInsets.all(20),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: AppColor.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "No new Complaints".tr,
              style: TextStyle(
                color: AppColor.backGroundColor,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 16),
            const Icon(Icons.notifications_off, size: 40, color: AppColor.grey),
          ],
        ),
      ),
    );
  }
}

// --- دالة الألوان بناءً على الحالات التي أرسلتها ---
Color _getStatusColor(String status) {
  switch (status) {
    case 'new':
      return Colors.blue; // أزرق للجديدة
    case 'need_more_info':
      return Colors.orange; // برتقالي لنقص المعلومات
    case 'resubmitted':
      return Colors.teal; // تيل للمُعادة
    case 'processing':
      return Colors.amber; // أصفر للقيد المعالجة
    case 'resolved':
      return Colors.green; // أخضر للمحلولة
    case 'rejected':
      return Colors.red; // أحمر للمرفوضة
    default:
      return Colors.blueGrey;
  }
}

// --- دالة النصوص العربية للحالات ---
String _getStatusLabel(String status) {
  switch (status) {
    case 'new':
      return "new".tr;
    case 'need_more_info':
      return "need_more_info".tr;
    case 'resubmitted':
      return "resubmitted".tr;
    case 'processing':
      return "processingة".tr;
    case 'resolved':
      return "resolved".tr;
    case 'rejected':
      return "rejected".tr;
    default:
      return status.toUpperCase();
  }
}

Widget _buildComplaintCard(Map complaint) {
  String status = (complaint["status"] ?? "new").toString().toLowerCase();
  Color statusColor = _getStatusColor(status);

  return InkWell(
    onTap: () => showBottomSheetDetails(complaint["id"]),
    child: Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 5,
            height: 60,
            decoration: BoxDecoration(
              color: statusColor,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  complaint["department"]?["name"] ?? "General",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "#${complaint["reference_number"] ?? "N/A"}",
                  style: TextStyle(color: Colors.grey[600], fontSize: 13),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: statusColor.withOpacity(0.2)),
            ),
            child: Text(
              _getStatusLabel(status),
              style: TextStyle(
                color: statusColor,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

void showBottomSheetDetails(int id) {
  final controller = Get.find<ShowComplaintsImp>();
  controller.findComplaints(id);

  Get.bottomSheet(
    GetBuilder<ShowComplaintsImp>(
      builder: (controller) {
        // التحقق من حالة الشكوى الحالية
        String currentStatus = (controller.selectedComplaint?["status"] ?? "")
            .toString()
            .toLowerCase();
        // تفعيل الزر فقط إذا كانت الحالة need_more_info
        bool isEditable = currentStatus == 'need_more_info';

        return SafeArea(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 50),
                Container(
                  height: 5,
                  width: 50,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  "Complaint Details".tr,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                const Divider(),
                Expanded(
                  child: ListView(
                    children: [
                      ComplaintInfoRow(
                        label: 'Type'.tr,
                        value: "${controller.selectedComplaint?["type"] ?? ""}",
                      ),
                      ComplaintInfoRow(
                        label: 'Location'.tr,
                        value:
                            "${controller.selectedComplaint?["location"] ?? ""}",
                      ),
                      ComplaintInfoRow(
                        label: 'Description'.tr,
                        value:
                            "${controller.selectedComplaint?["description"] ?? "No description"}",
                      ),
                      const SizedBox(height: 20),
                      _buildSectionTitle("Attachments".tr, Icons.attach_file),
                      const SizedBox(height: 10),
                      controller.hasFiles()
                          ? const FilesSection()
                          : Text("No attachments".tr),
                      const SizedBox(height: 20),
                      _buildSectionTitle("Notes".tr, Icons.note_alt_outlined),
                      const SizedBox(height: 10),
                      controller.hasNotes()
                          ? const NotesSection()
                          : Text("No notes yet".tr),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: MaterialButton(
                    // إذا لم تكن الحالة "نقص معلومات" يكون الزر null (معطل)
                    onPressed: isEditable
                        ? () => controller.editComplaints()
                        : null,
                    color: AppColor.backGroundColor,
                    // اللون في حال تم تعطيل الزر
                    disabledColor: Colors.grey[300],
                    minWidth: double.infinity,
                    height: 55,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Text(
                      isEditable
                          ? "Edit Complaint".tr
                          : "Modification not available".tr,
                      style: TextStyle(
                        color: isEditable ? Colors.white : Colors.grey[600],
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ),
    isScrollControlled: true,
  );
}

Widget _buildSectionTitle(String title, IconData icon) {
  return Row(
    children: [
      Icon(icon, size: 20, color: AppColor.backGroundColor),
      const SizedBox(width: 8),
      Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
    ],
  );
}
