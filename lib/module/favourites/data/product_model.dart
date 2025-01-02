class ProductItem {
  final String imageUrl;
  final String productName;
  final double rating;
  final int numberOfRatings;
  final double price;
  final double scratchedPrice;
  final String discount;

  ProductItem({
    required this.imageUrl,
    required this.productName,
    required this.rating,
    required this.numberOfRatings,
    required this.price,
    required this.scratchedPrice,
    required this.discount,
  });
}
