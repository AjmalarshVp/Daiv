// To parse this JSON data, do
//
//     final homePujaBookModel = homePujaBookModelFromJson(jsonString);

import 'dart:convert';

HomePujaBookModel homePujaBookModelFromJson(String str) => HomePujaBookModel.fromJson(json.decode(str));

String homePujaBookModelToJson(HomePujaBookModel data) => json.encode(data.toJson());

class HomePujaBookModel {
  // int? id;
  // int? userId;
  // int? pujaParentId;
  // String? pujaType;
  // num? paidAmount;
  // num? noOfMember;
  String? pujaBookingStatus;
  DateTime? startDate;
  DateTime? endDate;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? sessionId;
  String? paymentLink;
  String? orderId;

  HomePujaBookModel({
    // this.id,
    // this.userId,
    // this.pujaParentId,
    // this.pujaType,
    // this.paidAmount,
    // this.noOfMember,
    this.pujaBookingStatus,
    this.startDate,
    this.endDate,
    this.createdAt,
    this.updatedAt,
    this.sessionId,
    this.paymentLink,
    this.orderId,
  });

  factory HomePujaBookModel.fromJson(Map<String, dynamic> json) => HomePujaBookModel(
    // id: json["id"],
    // userId: json["userId"],
    // pujaParentId: json["pujaParentId"],
    // pujaType: json["pujaType"],
    // paidAmount: json["paidAmount"],
    // noOfMember: json["noOfMember"],
    pujaBookingStatus: json["pujaBookingStatus"],
    startDate: json["startDate"] == null ? null : DateTime.parse(json["startDate"]),
    endDate: json["endDate"] == null ? null : DateTime.parse(json["endDate"]),
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
    sessionId: json["sessionId"],
    paymentLink: json["paymentLink"],
    orderId: json["orderId"],
  );

  Map<String, dynamic> toJson() => {
    // "id": id,
    // "userId": userId,
    // "pujaParentId": pujaParentId,
    // "pujaType": pujaType,
    // "paidAmount": paidAmount,
    // "noOfMember": noOfMember,
    "pujaBookingStatus": pujaBookingStatus,
    "startDate": "${startDate!.year.toString().padLeft(4, '0')}-${startDate!.month.toString().padLeft(2, '0')}-${startDate!.day.toString().padLeft(2, '0')}",
    "endDate": "${endDate!.year.toString().padLeft(4, '0')}-${endDate!.month.toString().padLeft(2, '0')}-${endDate!.day.toString().padLeft(2, '0')}",
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "sessionId": sessionId,
    "paymentLink": paymentLink,
    "orderId": orderId,
  };
}
