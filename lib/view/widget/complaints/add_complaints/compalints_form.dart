import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/constant/app_color.dart';

class ComplaintsForm extends StatelessWidget {
  final int currentStep;

  final ValueChanged<int> onStepTapped;

  final Function onStepContinue;

  final VoidCallback? onStepCancel;

  final List<Step> stepsList;

  const ComplaintsForm({
    super.key,
    required this.currentStep,
    required this.onStepTapped,
    required this.onStepContinue,
    required this.onStepCancel,
    required this.stepsList,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 4),
      height: 670,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColor.backGroundColor, width: 3),
      ),
      child: Column(
        children: [
          const Icon(Icons.line_weight_sharp, color: AppColor.grey),
          Expanded(
            child: Stepper(
              type: StepperType.vertical,
              physics: const ClampingScrollPhysics(),
              currentStep: currentStep,
              onStepTapped: onStepTapped,
              onStepContinue: () => onStepContinue,
              onStepCancel: onStepCancel,
              controlsBuilder: (BuildContext context, ControlsDetails details) {
                return Row(
                  children: [
                    ElevatedButton(
                      onPressed: details.onStepContinue,
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            AppColor.backGroundColor, // لون زر Next
                      ),
                      child: Text(
                        "Next",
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
                        foregroundColor: Colors.red, // لون زر Back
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
    );
  }
}
