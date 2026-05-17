import 'package:get/get.dart';
import '../models/exercise_model.dart';

class ExerciseGalleryController extends GetxController {
  final selectedIndex = 0.obs;

  final exercises = <ExerciseModel>[
    ExerciseModel(
      title: 'Gait Training Level 2 Stability',
      subtitle: '',
      image: 'https://images.unsplash.com/photo-1518611012118-696072aa579a?auto=format&fit=crop&w=900&q=80',
      duration: '12 min',
      badge: 'PROSTHETIC',
      isVideo: true,
    ),
    ExerciseModel(
      title: 'Dynamic Range of Motion',
      subtitle: 'Joint flexibility focus',
      image: 'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?auto=format&fit=crop&w=900&q=80',
      isVideo: false,
    ),
  ].obs;
}