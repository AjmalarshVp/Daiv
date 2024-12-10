class AstroDetailsModel {
  final String name;
  final double value;
  final bool isSelected;
  final String image;

  AstroDetailsModel({
    required this.name,
    required this.value,
    this.isSelected = false,
    required this.image,
  });
}
