class BannersModel {
  final List<BannerModel> banners;
  final int pageNumber;
  final int pageSize;
  final int totalElements;
  final int totalPages;
  final bool lastPage;

  BannersModel({
    required this.banners,
    required this.pageNumber,
    required this.pageSize,
    required this.totalElements,
    required this.totalPages,
    required this.lastPage,
  });

  factory BannersModel.fromJson(Map<String, dynamic> json) => BannersModel(
        banners: List<BannerModel>.from(
            json["banners"].map((x) => BannerModel.fromJson(x))),
        pageNumber: json["pageNumber"],
        pageSize: json["pageSize"],
        totalElements: json["totalElements"],
        totalPages: json["totalPages"],
        lastPage: json["lastPage"],
      );
}

class BannerModel {
  final int bannerId;
  final int? productId;
  final int? subCategoryId;
  final String image;

  BannerModel({
    required this.bannerId,
    required this.productId,
    required this.subCategoryId,
    required this.image,
  });

  factory BannerModel.fromJson(Map<String, dynamic> json) => BannerModel(
        bannerId: json["bannerId"],
        productId: json["productId"],
        subCategoryId: json["subCategoryId"],
        image: json["image"],
      );
}
