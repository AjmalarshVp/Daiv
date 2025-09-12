// To parse this JSON data, do
//
//     final paymenttVerifyModel = paymenttVerifyModelFromJson(jsonString);

import 'dart:convert';

PaymentVerifyModel paymenttVerifyModelFromJson(String str) => PaymentVerifyModel.fromJson(json.decode(str));

String paymenttVerifyModelToJson(PaymentVerifyModel data) => json.encode(data.toJson());

class PaymentVerifyModel {
  final String? orderId;
  final String? orderStatus;
  final String? orderAmount;
  final String? orderCurrency;

  PaymentVerifyModel({
    this.orderId,
    this.orderStatus,
    this.orderAmount,
    this.orderCurrency,
  });

  factory PaymentVerifyModel.fromJson(Map<String, dynamic> json) => PaymentVerifyModel(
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
