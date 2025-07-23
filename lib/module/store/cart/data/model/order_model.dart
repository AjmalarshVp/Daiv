// To parse this JSON data, do
//
//     final pymnetOrderDetailsModel = pymnetOrderDetailsModelFromJson(jsonString);

import 'dart:convert';

PymnetOrderDetailsModel pymnetOrderDetailsModelFromJson(String str) => PymnetOrderDetailsModel.fromJson(json.decode(str));

String pymnetOrderDetailsModelToJson(PymnetOrderDetailsModel data) => json.encode(data.toJson());

class PymnetOrderDetailsModel {
  final int? orderId;
  final dynamic email;
  final List<OrderItem>? orderItems;
  final DateTime? orderDate;
  final Payment? payment;
  final double? totalAmount;
  final String? orderStatus;
  final String? cashFreeOrderId;
  final String? paymentSessionId;
  final String? status;
  final DateTime? orderExpiryTime;

  PymnetOrderDetailsModel({
    this.orderId,
    this.email,
    this.orderItems,
    this.orderDate,
    this.payment,
    this.totalAmount,
    this.orderStatus,
    this.cashFreeOrderId,
    this.paymentSessionId,
    this.status,
    this.orderExpiryTime,
  });

  factory PymnetOrderDetailsModel.fromJson(Map<String, dynamic> json) => PymnetOrderDetailsModel(
    orderId: json["orderId"],
    email: json["email"],
    orderItems: json["orderItems"] == null ? [] : List<OrderItem>.from(json["orderItems"]!.map((x) => OrderItem.fromJson(x))),
    orderDate: json["orderDate"] == null ? null : DateTime.parse(json["orderDate"]),
    payment: json["payment"] == null ? null : Payment.fromJson(json["payment"]),
    totalAmount: json["totalAmount"],
    orderStatus: json["orderStatus"],
    cashFreeOrderId: json["cashFreeOrderId"],
    paymentSessionId: json["paymentSessionId"],
    status: json["status"],
    orderExpiryTime: json["orderExpiryTime"] == null ? null : DateTime.parse(json["orderExpiryTime"]),
  );

  Map<String, dynamic> toJson() => {
    "orderId": orderId,
    "email": email,
    "orderItems": orderItems == null ? [] : List<dynamic>.from(orderItems!.map((x) => x.toJson())),
    "orderDate": "${orderDate!.year.toString().padLeft(4, '0')}-${orderDate!.month.toString().padLeft(2, '0')}-${orderDate!.day.toString().padLeft(2, '0')}",
    "payment": payment?.toJson(),
    "totalAmount": totalAmount,
    "orderStatus": orderStatus,
    "cashFreeOrderId": cashFreeOrderId,
    "paymentSessionId": paymentSessionId,
    "status": status,
    "orderExpiryTime": orderExpiryTime?.toIso8601String(),
  };
}

class OrderItem {
  final int? orderItemId;
  final Product? product;
  final int? quantity;
  final double? discount;
  final double? orderedProductPrice;

  OrderItem({
    this.orderItemId,
    this.product,
    this.quantity,
    this.discount,
    this.orderedProductPrice,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) => OrderItem(
    orderItemId: json["orderItemId"],
    product: json["product"] == null ? null : Product.fromJson(json["product"]),
    quantity: json["quantity"],
    discount: json["discount"],
    orderedProductPrice: json["orderedProductPrice"],
  );

  Map<String, dynamic> toJson() => {
    "orderItemId": orderItemId,
    "product": product?.toJson(),
    "quantity": quantity,
    "discount": discount,
    "orderedProductPrice": orderedProductPrice,
  };
}

class Product {
  final int? productId;
  final String? productName;
  final String? image1;
  final int? totalStock;
  final double? mrp;
  final double? discountPercentage;
  final bool? active;
  final bool? favourite;

  Product({
    this.productId,
    this.productName,
    this.image1,
    this.totalStock,
    this.mrp,
    this.discountPercentage,
    this.active,
    this.favourite,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    productId: json["productId"],
    productName: json["productName"],
    image1: json["image1"],
    totalStock: json["totalStock"],
    mrp: json["mrp"],
    discountPercentage: json["discountPercentage"],
    active: json["active"],
    favourite: json["favourite"],
  );

  Map<String, dynamic> toJson() => {
    "productId": productId,
    "productName": productName,
    "image1": image1,
    "totalStock": totalStock,
    "mrp": mrp,
    "discountPercentage": discountPercentage,
    "active": active,
    "favourite": favourite,
  };
}

class Payment {
  final int? paymentId;
  final String? paymentMethod;

  Payment({
    this.paymentId,
    this.paymentMethod,
  });

  factory Payment.fromJson(Map<String, dynamic> json) => Payment(
    paymentId: json["paymentId"],
    paymentMethod: json["paymentMethod"],
  );

  Map<String, dynamic> toJson() => {
    "paymentId": paymentId,
    "paymentMethod": paymentMethod,
  };
}
