class VariantModel {
  final String colorCode;
  final String colorName;
  final List<Size> sizes;

  VariantModel({
    required this.colorCode,
    required this.colorName,
    required this.sizes,
  });
}

class Size {
  final int variantId;
  final String sizeCode;
  final num size;
  final String sizeUnit;
  final num additionalPrice;
  final num discount;
  final bool inStock;
  final List<String> images;

  Size({
    required this.variantId,
    required this.sizeCode,
    required this.size,
    required this.sizeUnit,
    required this.additionalPrice,
    required this.discount,
    required this.inStock,
    required this.images,
  });
}
