class ExploreTempleDataWithAllItems {
  ExploreTempleDataWithAllItems({
    required this.templeId,
    required this.templeName,
    required this.templeHistory,
    required this.mainDeityName,
    required this.address,
    required this.country,
    required this.state,
    required this.city,
    required this.sevas,
    required this.prasadhams,
    required this.donations,
    required this.rating,
    required this.templeThumbnailUrl,
    required this.deityPhotoUrls,
    required this.templeInteriorImagesUrls,
    required this.templeExteriorImagesUrls,
    required this.favourite,
    required this.joined,
  });
  final num? templeId;
  final String? templeName;
  final String? templeHistory;
  final String? mainDeityName;
  final String? address;
  final String? country;
  final String? state;
  final String? city;
  final List<Donation> sevas;
  final List<Donation> prasadhams;
  final List<Donation> donations;
  final num? rating;
  final String? templeThumbnailUrl;
  final List<String> deityPhotoUrls;
  final List<String> templeInteriorImagesUrls;
  final List<String> templeExteriorImagesUrls;
  final bool? favourite;
  final bool? joined;

  ExploreTempleDataWithAllItems copyWith({
    num? templeId,
    String? templeName,
    String? templeHistory,
    String? mainDeityName,
    String? address,
    String? country,
    String? state,
    String? city,
    List<Donation>? sevas,
    List<Donation>? prasadhams,
    List<Donation>? donations,
    List<String>? deityPhotoUrls,
    List<String>? templeInteriorImagesUrls,
    List<String>? templeExteriorImagesUrls,
    num? rating,
    String? templeThumbnailUrl,
    bool? favourite,
    bool? joined,
  }) {
    return ExploreTempleDataWithAllItems(
      templeId: templeId ?? this.templeId,
      templeName: templeName ?? this.templeName,
      templeHistory: templeHistory ?? this.templeHistory,
      mainDeityName: mainDeityName ?? this.mainDeityName,
      address: address ?? this.address,
      country: country ?? this.country,
      state: state ?? this.state,
      city: city ?? this.city,
      sevas: sevas ?? this.sevas,
      prasadhams: prasadhams ?? this.prasadhams,
      donations: donations ?? this.donations,
      rating: rating ?? this.rating,
      templeThumbnailUrl: templeThumbnailUrl ?? this.templeThumbnailUrl,
      deityPhotoUrls: deityPhotoUrls ?? this.deityPhotoUrls,
      templeInteriorImagesUrls: templeInteriorImagesUrls ?? this.templeInteriorImagesUrls,
      templeExteriorImagesUrls: templeExteriorImagesUrls ?? this.templeExteriorImagesUrls,
      favourite: favourite ?? this.favourite,
      joined: joined ?? this.joined,
    );
  }

  factory ExploreTempleDataWithAllItems.fromJson(Map<String, dynamic> json){

    String? formattedTempleHistory = json["templeHistory"]?.toString().replaceAll("\n", " ").trim();


    return ExploreTempleDataWithAllItems(
      templeId: json["templeId"],
      templeName: json["templeName"],
      mainDeityName: json["mainDeityName"],
      address: json["address"],
      country: json["country"],
      state: json["state"],
      city: json["city"],
      templeHistory: formattedTempleHistory,
      sevas: json["sevas"] == null ? [] : List<Donation>.from(json["sevas"]!.map((x) => Donation.fromJson(x))),
      prasadhams: json["prasadhams"] == null ? [] : List<Donation>.from(json["prasadhams"]!.map((x) => Donation.fromJson(x))),
      donations: json["donations"] == null ? [] : List<Donation>.from(json["donations"]!.map((x) => Donation.fromJson(x))),
      rating: json["rating"],
      templeThumbnailUrl: json["templeThumbnailUrl"],
      deityPhotoUrls: json["deityPhotoUrls"] == null
          ? []
          : List<String>.from(json["deityPhotoUrls"].map((x) => x.toString())),
      templeInteriorImagesUrls: json["templeInteriorImagesUrls"] == null
          ? []
          : List<String>.from(json["templeInteriorImagesUrls"].map((x) => x.toString())),
      templeExteriorImagesUrls: json["templeExteriorImagesUrls"] == null
          ? []
          : List<String>.from(json["templeExteriorImagesUrls"].map((x) => x.toString())),
      favourite: json["favourite"],
      joined: json["joined"],
    );
  }

  Map<String, dynamic> toJson() => {
    "templeId": templeId,
    "templeName": templeName,
    "templeHistory": templeHistory,
    "mainDeityName": mainDeityName,
    "address": address,
    "country": country,
    "state": state,
    "city": city,
    "sevas": sevas.map((x) => x?.toJson()).toList(),
    "prasadhams": prasadhams.map((x) => x?.toJson()).toList(),
    "donations": donations.map((x) => x?.toJson()).toList(),
    "rating": rating,
    "templeThumbnailUrl": templeThumbnailUrl,
    "deityPhotoUrls": deityPhotoUrls,
    "templeInteriorImagesUrls": templeInteriorImagesUrls,
    "templeExteriorImagesUrls": templeExteriorImagesUrls,
    "favourite": favourite,
    "joined": joined,
  };

}

class Donation {
  Donation({
    required this.itemId,
    required this.itemName,
    required this.description,
    required this.price,
    required this.thumbnailUrl,
    required this.itemType,
    required this.quantity,
  });

  final num? itemId;
  final String? itemName;
  final String? description;
  final num? price;
  final String? thumbnailUrl;
  final String? itemType;
  final String? quantity;

  Donation copyWith({
    num? itemId,
    String? itemName,
    String? description,
    num? price,
    String? thumbnailUrl,
    String? itemType,
    String? quantity,
  }) {
    return Donation(
      itemId: itemId ?? this.itemId,
      itemName: itemName ?? this.itemName,
      description: description ?? this.description,
      price: price ?? this.price,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      itemType: itemType ?? this.itemType,
      quantity: quantity ?? this.quantity,
    );
  }

  factory Donation.fromJson(Map<String, dynamic> json){
    return Donation(
      itemId: json["itemId"],
      itemName: json["itemName"],
      description: json["description"],
      price: json["price"],
      thumbnailUrl: json["thumbnailUrl"],
      itemType: json["itemType"],
      quantity: json["quantity"],
    );
  }

  Map<String, dynamic> toJson() => {
    "itemId": itemId,
    "itemName": itemName,
    "description": description,
    "price": price,
    "thumbnailUrl": thumbnailUrl,
    "itemType": itemType,
    "quantity": quantity,
  };

}
