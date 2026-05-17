class ClinicModel {
  final String title;
  final String specialty;
  final String rating;
  final String patients;
  final String distance;
  final String status;
  final String badge;
  final bool isFavorite;
  final String image;

  ClinicModel({
    required this.title,
    required this.specialty,
    required this.rating,
    required this.patients,
    required this.distance,
    required this.status,
    required this.badge,
    required this.image,
    this.isFavorite = false,
  });
}