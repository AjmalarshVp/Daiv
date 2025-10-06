// To parse this JSON data, do
//
//     final orderList = orderListFromJson(jsonString);

import 'dart:convert';

OrderList orderListFromJson(String str) => OrderList.fromJson(json.decode(str));

String orderListToJson(OrderList data) => json.encode(data.toJson());

class OrderList {
  List<OrderDatum>? orderData;

  OrderList({
    this.orderData,
  });

  factory OrderList.fromJson(Map<String, dynamic> json) => OrderList(
    orderData: json["orderData"] == null ? [] : List<OrderDatum>.from(json["orderData"]!.map((x) => OrderDatum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "orderData": orderData == null ? [] : List<dynamic>.from(orderData!.map((x) => x.toJson())),
  };
}

class OrderDatum {
  int? id;
  String? orderItemType;
  String? name;
  String? description;
  num? quantity;
  num? price;
  String? location;
  String? orderItemName;
  String? status;
  DateTime? updatedAt;

  OrderDatum({
    this.id,
    this.orderItemType,
    this.orderItemName,
    this.name,
    this.description,
    this.quantity,
    this.price,
    this.location,
    this.status,
    this.updatedAt,
  });

  factory OrderDatum.fromJson(Map<String, dynamic> json) => OrderDatum(
    id: json["id"],
    orderItemType: json["orderItemType"],
    orderItemName: json["orderItemName"],
    name: json["name"],
    description: json["description"],
    quantity: json["quantity"],
    price: json["price"],
    location: json["location"],
    status: json["status"],
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "orderItemType": orderItemType,
    "name": name,
    "description": description,
    "quantity": quantity,
    "price": price,
    "location": location,
    "status": status,
    "updatedAt": updatedAt?.toIso8601String(),
  };
}
