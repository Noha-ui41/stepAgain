class AnalysisOptionModel {
  final String title;
  final String description;
  final String iconName;
  final bool recommended;
  final int confidence;

  AnalysisOptionModel({
    required this.title,
    required this.description,
    required this.iconName,
    this.recommended = false,
    this.confidence = 0,
  });
}