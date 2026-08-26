import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../controller/complaints/show_complaints_controller.dart';

class NotesSection extends StatelessWidget {
  const NotesSection({super.key});

  @override
  Widget build(BuildContext context) {
    ShowComplaintsImp controller = Get.put(ShowComplaintsImp());
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: controller.noteCount(),
      itemBuilder: (context, index) {
        return Card(
          elevation: 2,
          child: ListTile(
            leading: const Icon(Icons.note, color: Colors.blue),
            title: Text(
              "Note ${index + 1}",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(controller.getNote(index) ?? ""),
            trailing: const Icon(Icons.open_in_new),
          ),
        );
      },
    );
  }
}
