class CenterModel {
  final String title;
  final String? subtitle;
  final String? address;
  final String? badge;
  final String? rating;
  final String? reviews;
  final String? distance;
  final String? nextSlot;
  final String? buttonText;
  final bool highlighted;
  final bool blueCard;
  final String? imageUrl;

  CenterModel({
    required this.title,
    this.subtitle,
    this.address,
    this.badge,
    this.rating,
    this.reviews,
    this.distance,
    this.nextSlot,
    this.buttonText,
    this.highlighted = false,
    this.blueCard = false,
    this.imageUrl,
  });
}