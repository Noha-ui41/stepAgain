class SelectedCenterModel {
  final String name;
  final String address;
  final String city;
  final String zip;
  final bool highlighted;

  SelectedCenterModel({
    required this.name,
    required this.address,
    required this.city,
    required this.zip,
    this.highlighted = true,
  });
}