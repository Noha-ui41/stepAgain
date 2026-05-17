import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CatalogController extends GetxController {
  final searchController = TextEditingController();

  final filters = <String>[
    'Upper Limbs',
    'Lower Limbs',
    'Components',
    'Accessories',
  ];

  final suggestions = <String>[
    'Microprocessor Knees',
    'Myoelectric Hands',
    'Active Vacuum Sockets',
    'Carbon Fiber Feet',
  ];

  final selectedFilterIndex = 0.obs;
  final selectedSuggestionIndex = (-1).obs;

  void selectFilter(int index) {
    selectedFilterIndex.value = index;
  }

  void selectSuggestion(int index) {
    selectedSuggestionIndex.value = index;
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}


