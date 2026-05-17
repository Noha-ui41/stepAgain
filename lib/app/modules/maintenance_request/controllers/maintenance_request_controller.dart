import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_agine/app/routes/app_routes.dart';

class MaintenanceRequestController extends GetxController {
  final issueController = TextEditingController();

  final quickOptions = <String>[
    'Not fitting',
    'Pain',
    'Broken part',
    'Noisy joint',
  ];

  final selectedChipIndex = (-1).obs;

  void selectChip(int index) {
    selectedChipIndex.value = index;
  }

  void onNext() {
    final issue = issueController.text.trim();
     Get.toNamed(Routes.uploadIssue);
  }

  @override
  void onClose() {
    issueController.dispose();
    super.onClose();
  }
}