class ExerciseModel {
  final String title;
  final String subtitle;
  final String? duration;
  final String? badge;
  final String image;
  final bool isVideo;

  ExerciseModel({
    required this.title,
    required this.subtitle,
    required this.image,
    this.duration,
    this.badge,
    this.isVideo = false,
  });
}