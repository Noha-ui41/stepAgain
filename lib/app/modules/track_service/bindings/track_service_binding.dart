import 'package:get/get.dart';
import '../controllers/track_service_controller.dart';

class TrackServiceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TrackServiceController>(() => TrackServiceController());
  }
}