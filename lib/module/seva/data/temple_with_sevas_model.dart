class TempleWithSevasModel {
  TempleWithSevasModel({
    required this.templeId,
    required this.templeName,
    required this.templeHistory,
    required this.mainDeityName,
    required this.address,
    required this.country,
    required this.state,
    required this.city,
    required this.sevas,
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
  final List<Seva> sevas;
  final num? rating;
  final String? templeThumbnailUrl;
  final bool? favourite;

  TempleWithSevasModel copyWith({
    num? templeId,
    String? templeName,
    String? templeHistory,
    String? mainDeityName,
    String? address,
    String? country,
    String? state,
    String? city,
    List<Seva>? sevas,
    num? rating,
    String? templeThumbnailUrl,
    bool? favourite,
  }) {
    return TempleWithSevasModel(
      templeId: templeId ?? this.templeId,
      templeName: templeName ?? this.templeName,
      templeHistory: templeHistory ?? this.templeHistory,
      mainDeityName: mainDeityName ?? this.mainDeityName,
      address: address ?? this.address,
      country: country ?? this.country,
      state: state ?? this.state,
      city: city ?? this.city,
      sevas: sevas ?? this.sevas,
      rating: rating ?? this.rating,
      templeThumbnailUrl: templeThumbnailUrl ?? this.templeThumbnailUrl,
      favourite: favourite ?? this.favourite,
    );
  }

  factory TempleWithSevasModel.fromJson(Map<String, dynamic> json){
    return TempleWithSevasModel(
      templeId: json["templeId"],
      templeName: json["templeName"],
      templeHistory: json["templeHistory"],
      mainDeityName: json["mainDeityName"],
      address: json["address"],
      country: json["country"],
      state: json["state"],
      city: json["city"],
      sevas: json["sevas"] == null ? [] : List<Seva>.from(json["sevas"]!.map((x) => Seva.fromJson(x))),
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
    "sevas": sevas.map((x) => x?.toJson()).toList(),
    "rating": rating,
    "templeThumbnailUrl": templeThumbnailUrl,
    "favourite": favourite,
  };

}

class Seva {
  Seva({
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

  Seva copyWith({
    num? itemId,
    String? itemName,
    String? description,
    num? price,
    String? thumbnailUrl,
    String? itemType,
  }) {
    return Seva(
      itemId: itemId ?? this.itemId,
      itemName: itemName ?? this.itemName,
      description: description ?? this.description,
      price: price ?? this.price,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      itemType: itemType ?? this.itemType,
    );
  }

  factory Seva.fromJson(Map<String, dynamic> json){
    return Seva(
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