import 'package:get/get.dart';
import 'package:step_agine/app/modules/exercise_gallery/controllers/exercise_controller.dart';

class ExerciseGalleryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ExerciseGalleryController>(() => ExerciseGalleryController());
  }
}