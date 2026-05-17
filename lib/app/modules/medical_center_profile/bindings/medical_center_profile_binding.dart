import 'package:get/get.dart';
import '../controllers/medical_center_profile_controller.dart';

class MedicalCenterProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MedicalCenterProfileController>(
      () => MedicalCenterProfileController(),
    );
  }
}