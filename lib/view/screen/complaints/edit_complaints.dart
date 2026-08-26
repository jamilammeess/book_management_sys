import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:government_complaints/view/widget/complaints/add_complaints/add_multi_image_widget.dart';

import '../../../../../core/constant/app_color.dart';
import '../../../controller/add_multi_image_controller.dart';
import '../../../controller/complaints/edit_complaints_controller.dart'
    show EditComplaintsControllerImp;
import '../../../data/data_source/static/government_entities/government_entities_list.dart';
import '../../widget/complaints/add_complaints/complaints_text_form_widget.dart';
import '../../widget/complaints/edit_complaints/governement_edit_complaints.dart'
    show GovernmentEntitiesWidgetEdit;
import '../../widget/complaints/title_complaints_widget.dart';

class EditeComplaints extends StatelessWidget {
  const EditeComplaints({super.key});

  @override
  Widget build(BuildContext context) {
    EditComplaintsControllerImp controller = Get.put(
      EditComplaintsControllerImp(),
    );
    final controllerImg = Get.put(AddMultiImageController());
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColor.backGroundColor2,
        floatingActionButton: FloatingActionButton(
          backgroundColor: AppColor.chosenButten,
          onPressed: () {
            controller.editComplaints();
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.bookmark_added_outlined, color: AppColor.white),
              Text(
                'Save'.tr,
                style: TextStyle(
                  color: AppColor.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: GetBuilder<EditComplaintsControllerImp>(
            builder: (controller) {
              /// ✨ الخطوات هنا داخل GetBuilder
              final stepsList = [
                Step(
                  isActive: controller.currentStep == 0,
                  state: controller.currentStep == 0
                      ? StepState.editing
                      : StepState.indexed,
                  title: Text("Designated Government Agency".tr),
                  subtitle: Text(
                    controller.selectedGovernmentIndex >= 0
                        ? GovernmentEntitiesList[controller
                                  .selectedGovernmentIndex]
                              .governmentName
                        : "Please select".tr,
                  ),
                  content: GovernmentEntitiesWidgetEdit(
                    selectedIndex: controller.selectedGovernmentIndex,
                  ),
                ),

                /// Step 2
                Step(
                  isActive: controller.currentStep == 1,
                  state: controller.currentStep == 1
                      ? StepState.editing
                      : StepState.indexed,
                  title: Text("Enter the problem type".tr),
                  subtitle: Text(
                    controller.problemType.text.isNotEmpty
                        ? controller.problemType.text
                        : "Please enter problem type".tr,
                  ),
                  content: Form(
                    key: controller.formState1,
                    child: ComplaintsTextFormWidget(
                      myController: controller.problemType,
                      textForm: 'problem type'.tr,
                      icon: Icons.report_problem_outlined,
                      hint: 'write here'.tr,
                      keyboardType: TextInputType.visiblePassword,
                      invisible: false,
                    ),
                  ),
                ),

                /// Step 3
                Step(
                  isActive: controller.currentStep == 2,
                  state: controller.currentStep == 2
                      ? StepState.editing
                      : StepState.indexed,
                  title: Text("Enter Location".tr),
                  subtitle: Text(
                    controller.location.text.isNotEmpty
                        ? controller.location.text
                        : "pleas Enter location".tr,
                  ),
                  content: Form(
                    key: controller.formState2,
                    child: ComplaintsTextFormWidget(
                      myController: controller.location,
                      textForm: 'location'.tr,
                      icon: Icons.location_on,
                      hint: '..................',
                      keyboardType: TextInputType.visiblePassword,
                      invisible: false,
                    ),
                  ),
                ),

                /// Step 4
                Step(
                  isActive: controller.currentStep == 3,
                  state: controller.currentStep == 3
                      ? StepState.editing
                      : StepState.indexed,
                  title: Text("Enter the problem description".tr),
                  subtitle: Text(
                    controller.description.text.isNotEmpty
                        ? controller.description.text
                        : "Enter description pleas".tr,
                  ),
                  content: Form(
                    key: controller.formState3,
                    child: ComplaintsTextFormWidget(
                      myController: controller.description,
                      textForm: 'description'.tr,
                      icon: Icons.description_outlined,
                      hint: '..................',
                      keyboardType: TextInputType.visiblePassword,
                      invisible: false,
                    ),
                  ),
                ),

                /// Step 5
                Step(
                  isActive: controller.currentStep == 4,
                  state: controller.currentStep == 4
                      ? StepState.editing
                      : StepState.indexed,
                  title: Text("Add image".tr),
                  subtitle: Text("image".tr),
                  content: const AddMultiImageWidget(),
                ),
              ];

              return SingleChildScrollView(
                child: Column(
                  spacing: 20,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Get.back(),
                          icon: Icon(
                            Icons.arrow_back,
                            size: 30,
                            color: AppColor.backGroundColor,
                          ),
                        ),
                        TitleOfServices(title: 'Edite Complaint Form'.tr),
                      ],
                    ),
                    Text(
                      'complete this form'.tr,
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      height: 630,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: AppColor.backGroundColor,
                          width: 3,
                        ),
                      ),
                      child: Column(
                        children: [
                          const Icon(
                            Icons.line_weight_sharp,
                            color: AppColor.grey,
                          ),
                          Expanded(
                            child: Stepper(
                              type: StepperType.vertical,
                              physics: const ClampingScrollPhysics(),
                              currentStep: controller.currentStep,
                              onStepTapped: controller.onTapStep,
                              onStepContinue: () =>
                                  controller.nextStep(stepsList.length),
                              onStepCancel: controller.lastStep,
                              controlsBuilder:
                                  (
                                    BuildContext context,
                                    ControlsDetails details,
                                  ) {
                                    return Row(
                                      children: [
                                        ElevatedButton(
                                          onPressed: details.onStepContinue,
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: AppColor
                                                .backGroundColor, // لون زر Next
                                          ),
                                          child: Text(
                                            "Next".tr,
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: AppColor.white,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        TextButton(
                                          onPressed: details.onStepCancel,
                                          style: TextButton.styleFrom(
                                            foregroundColor:
                                                Colors.red, // لون زر Back
                                          ),
                                          child: Text("Back".tr),
                                        ),
                                      ],
                                    );
                                  },
                              steps: stepsList,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
