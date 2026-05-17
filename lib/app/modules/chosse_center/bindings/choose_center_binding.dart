import 'package:get/get.dart';
import '../controllers/choose_center_controller.dart';

class ChooseCenterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ChooseCenterController>(() => ChooseCenterController());
  }
}