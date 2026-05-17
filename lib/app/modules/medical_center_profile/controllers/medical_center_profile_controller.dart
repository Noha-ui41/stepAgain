import 'package:get/get.dart';

class MedicalCenterProfileController extends GetxController {
  final selectedSpecialtyIndex = 0.obs;

  final specialties = [
    {'title': 'Artificial Limbs', 'icon': '🦾'},
    {'title': 'Orthotic Devices', 'icon': '🦿'},
    {'title': 'Rehabilitation', 'icon': '♻️'},
    {'title': 'Prosthetic Care', 'icon': '🩺'},
  ];
}