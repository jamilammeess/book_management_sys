import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../controller/complaints/edit_complaints_controller.dart'
    show EditComplaintsControllerImp;
import '../../../../core/constant/app_color.dart';
import '../../../../data/data_source/static/government_entities/government_entities_list.dart';

class GovernmentEntitiesWidgetEdit extends StatelessWidget {
  final int selectedIndex;

  const GovernmentEntitiesWidgetEdit({Key? key, required this.selectedIndex})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    EditComplaintsControllerImp controller = Get.put(
      EditComplaintsControllerImp(),
    );
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 3.2,
      ),
      itemCount: GovernmentEntitiesList.length,
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () {
            controller.selectGovernment(index);
            print(index);
          },
          child: AnimatedContainer(
            padding: const EdgeInsets.all(10),
            duration: const Duration(milliseconds: 300),
            decoration: BoxDecoration(
              color: selectedIndex == index
                  ? AppColor.borderTextForm
                  : AppColor.backGroundColor2,
              border: Border.all(width: 1, color: AppColor.backGroundColor),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              GovernmentEntitiesList[index].governmentName,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: selectedIndex == index ? AppColor.white : AppColor.black,
              ),
            ),
          ),
        );
      },
    );
  }
}
