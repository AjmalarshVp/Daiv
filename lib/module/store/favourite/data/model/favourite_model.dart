class FavouriteModel {
  final List<FavProductOverview> products;
  final int pageNumber;
  final int pageSize;
  final int totalElements;
  final int totalPages;
  final bool lastPage;

  FavouriteModel({
    required this.products,
    required this.pageNumber,
    required this.pageSize,
    required this.totalElements,
    required this.totalPages,
    required this.lastPage,
  });

  factory FavouriteModel.fromJson(Map<String, dynamic> json) => FavouriteModel(
        products: List<FavProductOverview>.from(
            json["products"].map((x) => FavProductOverview.fromJson(x))),
        pageNumber: json["pageNumber"],
        pageSize: json["pageSize"],
        totalElements: json["totalElements"],
        totalPages: json["totalPages"],
        lastPage: json["lastPage"],
      );
}

class FavProductOverview {
  final int productId;
  final String productName;
  final String image1;
  final bool favourite;
  final num mrp;
  final num sellingPrice;
  final num rating;
  final int ratingCount;
  final bool inStock;

  FavProductOverview({
    required this.productId,
    required this.productName,
    required this.image1,
    required this.mrp,
    required this.sellingPrice,
    required this.favourite,
    required this.rating,
    required this.ratingCount,
    required this.inStock,
  });

  factory FavProductOverview.fromJson(Map<String, dynamic> json) =>
      FavProductOverview(
        productId: json["productId"],
        productName: json["productName"],
        image1: json["image1"],
        mrp: json["mrp"],
        sellingPrice: json["sellingPrice"],
        favourite: json["favourite"],
        rating: 0,
        ratingCount: 0,
        inStock: true,
      );
}
