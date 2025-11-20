class TempleWithPrasadhamsModel {
  TempleWithPrasadhamsModel({
    required this.templeId,
    required this.templeName,
    required this.templeHistory,
    required this.mainDeityName,
    required this.address,
    required this.country,
    required this.state,
    required this.city,
    required this.prasadhams,
    required this.rating,
    required this.templeThumbnailUrl,
    required this.favourite,
  });

  final num? templeId;
  final String? templeName;
  final String? templeHistory;
  final String? mainDeityName;
  final String? address;
  final String? country;
  final String? state;
  final String? city;
  final List<Prasadham> prasadhams;
  final num? rating;
  final String? templeThumbnailUrl;
  final bool? favourite;

  TempleWithPrasadhamsModel copyWith({
    num? templeId,
    String? templeName,
    String? templeHistory,
    String? mainDeityName,
    String? address,
    String? country,
    String? state,
    String? city,
    List<Prasadham>? prasadhams,
    num? rating,
    String? templeThumbnailUrl,
    bool? favourite,
  }) {
    return TempleWithPrasadhamsModel(
      templeId: templeId ?? this.templeId,
      templeName: templeName ?? this.templeName,
      templeHistory: templeHistory ?? this.templeHistory,
      mainDeityName: mainDeityName ?? this.mainDeityName,
      address: address ?? this.address,
      country: country ?? this.country,
      state: state ?? this.state,
      city: city ?? this.city,
      prasadhams: prasadhams ?? this.prasadhams,
      rating: rating ?? this.rating,
      templeThumbnailUrl: templeThumbnailUrl ?? this.templeThumbnailUrl,
      favourite: favourite ?? this.favourite,
    );
  }

  factory TempleWithPrasadhamsModel.fromJson(Map<String, dynamic> json){
    return TempleWithPrasadhamsModel(
      templeId: json["templeId"],
      templeName: json["templeName"],
      templeHistory: json["templeHistory"],
      mainDeityName: json["mainDeityName"],
      address: json["address"],
      country: json["country"],
      state: json["state"],
      city: json["city"],
      prasadhams: json["prasadhams"] == null ? [] : List<Prasadham>.from(json["prasadhams"]!.map((x) => Prasadham.fromJson(x))),
      rating: json["rating"],
      templeThumbnailUrl: json["templeThumbnailUrl"],
      favourite: json["favourite"],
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
    "prasadhams": prasadhams.map((x) => x?.toJson()).toList(),
    "rating": rating,
    "templeThumbnailUrl": templeThumbnailUrl,
    "favourite": favourite,
  };

}

class Prasadham {
  Prasadham({
    required this.itemId,
    required this.itemName,
    required this.description,
    required this.price,
    required this.thumbnailUrl,
    required this.itemType,
  });

  final num? itemId;
  final String? itemName;
  final String? description;
  final num? price;
  final String? thumbnailUrl;
  final String? itemType;

  Prasadham copyWith({
    num? itemId,
    String? itemName,
    String? description,
    num? price,
    String? thumbnailUrl,
    String? itemType,
  }) {
    return Prasadham(
      itemId: itemId ?? this.itemId,
      itemName: itemName ?? this.itemName,
      description: description ?? this.description,
      price: price ?? this.price,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      itemType: itemType ?? this.itemType,
    );
  }

  factory Prasadham.fromJson(Map<String, dynamic> json){
    return Prasadham(
      itemId: json["itemId"],
      itemName: json["itemName"],
      description: json["description"],
      price: json["price"],
      thumbnailUrl: json["thumbnailUrl"],
      itemType: json["itemType"],
    );
  }

  Map<String, dynamic> toJson() => {
    "itemId": itemId,
    "itemName": itemName,
    "description": description,
    "price": price,
    "thumbnailUrl": thumbnailUrl,
    "itemType": itemType,
  };

}
