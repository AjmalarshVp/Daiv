// To parse this JSON data, do
//
//     final sevaCart = sevaCartFromJson(jsonString);

import 'dart:convert';

SevaCart sevaCartFromJson(String str) => SevaCart.fromJson(json.decode(str));

String sevaCartToJson(SevaCart data) => json.encode(data.toJson());

class SevaCart {
  final int? cartId;
  final List<dynamic>? prasadhamCartItems;
  final List<SevaCartItem>? sevaCartItems;
  final List<DonationCartItem>? donationCartItems;
  final CoinsRedeemResponse? coinsRedeemResponse;
  final double? totalPrasadhamAmount;
  final double? totalDonationAmount;
  final double? totalSevaAmount;
  final double? totalAmount;
  final double? grandTotalAmount;

  SevaCart({
    this.cartId,
    this.prasadhamCartItems,
    this.sevaCartItems,
    this.donationCartItems,
    this.coinsRedeemResponse,
    this.totalPrasadhamAmount,
    this.totalDonationAmount,
    this.totalSevaAmount,
    this.totalAmount,
    this.grandTotalAmount,
  });

  factory SevaCart.fromJson(Map<String, dynamic> json) => SevaCart(
        cartId: json["cartId"],
        prasadhamCartItems: json["prasadhamCartItems"] == null
            ? []
            : List<dynamic>.from(json["prasadhamCartItems"]!.map((x) => x)),
        sevaCartItems: json["sevaCartItems"] == null
            ? []
            : List<SevaCartItem>.from(
                json["sevaCartItems"]!.map((x) => SevaCartItem.fromJson(x))),
        donationCartItems: json["donationCartItems"] == null
            ? []
            : List<DonationCartItem>.from(json["donationCartItems"]!
                .map((x) => DonationCartItem.fromJson(x))),
        coinsRedeemResponse: json["coinsRedeemResponse"] == null
            ? null
            : CoinsRedeemResponse.fromJson(json["coinsRedeemResponse"]),
        totalPrasadhamAmount: json["totalPrasadhamAmount"],
        totalDonationAmount: json["totalDonationAmount"],
        totalSevaAmount: json["totalSevaAmount"],
        totalAmount: json["totalAmount"],
        grandTotalAmount: json["grandTotalAmount"],
      );

  Map<String, dynamic> toJson() => {
        "cartId": cartId,
        "prasadhamCartItems": prasadhamCartItems == null
            ? []
            : List<dynamic>.from(prasadhamCartItems!.map((x) => x)),
        "sevaCartItems": sevaCartItems == null
            ? []
            : List<dynamic>.from(sevaCartItems!.map((x) => x.toJson())),
        "donationCartItems": donationCartItems == null
            ? []
            : List<dynamic>.from(donationCartItems!.map((x) => x.toJson())),
        "coinsRedeemResponse": coinsRedeemResponse?.toJson(),
        "totalPrasadhamAmount": totalPrasadhamAmount,
        "totalDonationAmount": totalDonationAmount,
        "totalSevaAmount": totalSevaAmount,
        "totalAmount": totalAmount,
        "grandTotalAmount": grandTotalAmount,
      };
}

class CoinsRedeemResponse {
  final num? redeemableCoins;
  final double? oneCoinValue;
  final double? deductedAmount;
  final double? userCoins;

  CoinsRedeemResponse({
    this.redeemableCoins,
    this.oneCoinValue,
    this.deductedAmount,
    this.userCoins,
  });

  factory CoinsRedeemResponse.fromJson(Map<String, dynamic> json) =>
      CoinsRedeemResponse(
        redeemableCoins: json["redeemableCoins"],
        oneCoinValue: json["oneCoinValue"]?.toDouble(),
        deductedAmount: json["deductedAmount"],
        userCoins: json["userCoins"],
      );

  Map<String, dynamic> toJson() => {
        "redeemableCoins": redeemableCoins,
        "oneCoinValue": oneCoinValue,
        "deductedAmount": deductedAmount,
        "userCoins": userCoins,
      };
}

class SevaCartItem {
  final int? id;
  final String? name;
  final double? price;
  final DateTime? sevaDate;
  final List<SevaParticipant>? sevaParticipant;

  SevaCartItem(
      {this.id, this.name, this.price, this.sevaDate, this.sevaParticipant});

  factory SevaCartItem.fromJson(Map<String, dynamic> json) => SevaCartItem(
        id: json["id"],
        name: json["name"],
        price: json["price"],
        sevaDate:
            json["sevaDate"] == null ? null : DateTime.parse(json["sevaDate"]),
        sevaParticipant: json["sevaParticipant"] == null
            ? []
            : List<SevaParticipant>.from(json["sevaParticipant"]!
                .map((x) => SevaParticipant.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "price": price,
        "sevaDate":
            "${sevaDate!.year.toString().padLeft(4, '0')}-${sevaDate!.month.toString().padLeft(2, '0')}-${sevaDate!.day.toString().padLeft(2, '0')}",
        "sevaParticipant": sevaParticipant == null
            ? []
            : List<dynamic>.from(sevaParticipant!.map((x) => x.toJson())),
      };
}

class DonationCartItem {
  final int? id;
  final String? name;
  final double? amount;

  DonationCartItem({
    this.id,
    this.name,
    this.amount,
  });

  factory DonationCartItem.fromJson(Map<String, dynamic> json) =>
      DonationCartItem(
        id: json["id"],
        name: json["name"],
        amount: json["amount"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "amount": amount,
      };
}

class SevaParticipant {
  final int? participantId;
  final int? orderId;
  final String? name;
  final String? gotra;
  final String? rashi;
  final String? nakshatra;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  SevaParticipant({
    this.participantId,
    this.orderId,
    this.name,
    this.gotra,
    this.rashi,
    this.nakshatra,
    this.createdAt,
    this.updatedAt,
  });

  factory SevaParticipant.fromJson(Map<String, dynamic> json) =>
      SevaParticipant(
        participantId: json["participantId"],
        orderId: json["orderId"],
        name: json["name"],
        gotra: json["gotra"],
        rashi: json["rashi"],
        nakshatra: json["nakshatra"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
      );

  Map<String, dynamic> toJson() => {
        "participantId": participantId,
        "orderId": orderId,
        "name": name,
        "gotra": gotra,
        "rashi": rashi,
        "nakshatra": nakshatra,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
      };
}
