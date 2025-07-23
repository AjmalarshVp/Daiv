// To parse this JSON data, do
//
//     final paymenttVerifyModel = paymenttVerifyModelFromJson(jsonString);

import 'dart:convert';

PaymenttVerifyModel paymenttVerifyModelFromJson(String str) => PaymenttVerifyModel.fromJson(json.decode(str));

String paymenttVerifyModelToJson(PaymenttVerifyModel data) => json.encode(data.toJson());

class PaymenttVerifyModel {
  final String? orderId;
  final String? orderStatus;
  final String? orderAmount;
  final String? orderCurrency;

  PaymenttVerifyModel({
    this.orderId,
    this.orderStatus,
    this.orderAmount,
    this.orderCurrency,
  });

  factory PaymenttVerifyModel.fromJson(Map<String, dynamic> json) => PaymenttVerifyModel(
    orderId: json["order_id"],
    orderStatus: json["order_status"],
    orderAmount: json["order_amount"],
    orderCurrency: json["order_currency"],
  );

  Map<String, dynamic> toJson() => {
    "order_id": orderId,
    "order_status": orderStatus,
    "order_amount": orderAmount,
    "order_currency": orderCurrency,
  };
}
