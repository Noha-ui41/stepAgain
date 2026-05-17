class SecureChatModel {
  final String title;
  final String subtitle;
  final String? image;
  final bool isSelected;

  SecureChatModel({
    required this.title,
    required this.subtitle,
    this.image,
    this.isSelected = false,
  });
}