class UploadedDocModel {
  final String? imageAsset;
  final String title;
  final String subtitle;
  final bool isAddMore;

  UploadedDocModel({
    required this.title,
    required this.subtitle,
    this.imageAsset,
    this.isAddMore = false,
  });
}