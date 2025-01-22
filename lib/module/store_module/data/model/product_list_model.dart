class ProductListModel {
  final List<ProductOverview> response;
  final int pageNumber;
  final int pageSize;
  final int totalElements;
  final int totalPages;
  final bool lastPage;

  ProductListModel({
    required this.response,
    required this.pageNumber,
    required this.pageSize,
    required this.totalElements,
    required this.totalPages,
    required this.lastPage,
  });

  factory ProductListModel.fromJson(Map<String, dynamic> json) =>
      ProductListModel(
        response: List<ProductOverview>.from(
            json["response"].map((x) => ProductOverview.fromJson(x))),
        pageNumber: json["pageNumber"],
        pageSize: json["pageSize"],
        totalElements: json["totalElements"],
        totalPages: json["totalPages"],
        lastPage: json["lastPage"],
      );
}

class ProductOverview {
  final int productId;
  final String productName;
  final String imageUrl;
  final int mrp;
  final int sellingPrice;
  final int rating;
  final int ratingCount;
  final bool inStock;
  final bool favourite;

  ProductOverview({
    required this.productId,
    required this.productName,
    required this.imageUrl,
    required this.mrp,
    required this.sellingPrice,
    required this.rating,
    required this.ratingCount,
    required this.inStock,
    required this.favourite,
  });

  factory ProductOverview.fromJson(Map<String, dynamic> json) =>
      ProductOverview(
        productId: json["productId"],
        productName: json["productName"],
        imageUrl: json["imageUrl"],
        mrp: json["mrp"],
        sellingPrice: json["sellingPrice"],
        rating: json["rating"],
        ratingCount: json["ratingCount"],
        inStock: json["inStock"],
        favourite: json["favourite"],
      );
}
