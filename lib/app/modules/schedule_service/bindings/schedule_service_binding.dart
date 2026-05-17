import 'package:get/get.dart';
import '../controllers/schedule_service_controller.dart';

class ScheduleServiceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ScheduleServiceController>(
      () => ScheduleServiceController(),
    );
  }
}