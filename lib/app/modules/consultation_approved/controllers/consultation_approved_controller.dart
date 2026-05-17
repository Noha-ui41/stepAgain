// import 'package:get/get.dart';
// import '../models/consultation_approved_model.dart';

// class ConsultationApprovedController extends GetxController {
//   late final ConsultationApprovedModel consultation;

//   final selectedNavIndex = 1.obs;

//   @override
//   void onInit() {
//     super.onInit();
//     consultation = Get.arguments as ConsultationApprovedModel;
//   }

//   void changeNav(int index) {
//     selectedNavIndex.value = index;
//   }
// }
import 'package:get/get.dart';
import '../models/consultation_approved_model.dart';

class ConsultationApprovedController extends GetxController {
  ConsultationApprovedModel? consultation;

  final selectedNavIndex = 1.obs;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is ConsultationApprovedModel) {
      consultation = args;
    }
  }

  void changeNav(int index) {
    selectedNavIndex.value = index;
  }
}
