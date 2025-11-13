class ProductOrderDetails {
  int? orderId;
  List<ProductList>? productList;
  dynamic deliveryDate;
  DateTime? orderDate;
  List<OrderStatus>? orderStatuses;
  Address? address;
  double? itemTotal;
  double? tax;
  double? couponDiscount;
  double? mudraSavings;
  double? platformFee;
  double? totalAmount;

  ProductOrderDetails({
    this.orderId,
    this.productList,
    this.deliveryDate,
    this.orderDate,
    this.orderStatuses,
    this.address,
    this.itemTotal,
    this.tax,
    this.couponDiscount,
    this.mudraSavings,
    this.platformFee,
    this.totalAmount,
  });

  factory ProductOrderDetails.fromJson(Map<String, dynamic> json) =>
      ProductOrderDetails(
        orderId: json["orderId"],
        productList: json["productList"] == null
            ? []
            : List<ProductList>.from(
                json["productList"]!.map((x) => ProductList.fromJson(x))),
        deliveryDate: json["deliveryDate"],
        orderDate: json["orderDate"] == null
            ? null
            : DateTime.parse(json["orderDate"]),
        orderStatuses: json["orderStatuses"] == null
            ? []
            : List<OrderStatus>.from(
                json["orderStatuses"]!.map((x) => OrderStatus.fromJson(x))),
        address:
            json["address"] == null ? null : Address.fromJson(json["address"]),
        itemTotal: json["itemTotal"],
        tax: json["tax"],
        couponDiscount: json["couponDiscount"],
        mudraSavings: json["mudraSavings"],
        platformFee: json["platformFee"],
        totalAmount: json["totalAmount"],
      );

  Map<String, dynamic> toJson() => {
        "orderId": orderId,
        "productList": productList == null
            ? []
            : List<dynamic>.from(productList!.map((x) => x.toJson())),
        "deliveryDate": deliveryDate,
        "orderDate": orderDate?.toIso8601String(),
        "orderStatuses": orderStatuses == null
            ? []
            : List<dynamic>.from(orderStatuses!.map((x) => x.toJson())),
        "address": address?.toJson(),
        "itemTotal": itemTotal,
        "tax": tax,
        "couponDiscount": couponDiscount,
        "mudraSavings": mudraSavings,
        "platformFee": platformFee,
        "totalAmount": totalAmount,
      };
}

class Address {
  int? addressId;
  String? name;
  String? phoneNumber;
  String? addressLine1;
  String? addressLine2;
  String? city;
  String? state;
  String? country;
  String? pinCode;
  bool? isDefault;

  Address({
    this.addressId,
    this.name,
    this.phoneNumber,
    this.addressLine1,
    this.addressLine2,
    this.city,
    this.state,
    this.country,
    this.pinCode,
    this.isDefault,
  });

  factory Address.fromJson(Map<String, dynamic> json) => Address(
        addressId: json["addressId"],
        name: json["name"],
        phoneNumber: json["phoneNumber"],
        addressLine1: json["addressLine1"],
        addressLine2: json["addressLine2"],
        city: json["city"],
        state: json["state"],
        country: json["country"],
        pinCode: json["pinCode"],
        isDefault: json["isDefault"],
      );

  Map<String, dynamic> toJson() => {
        "addressId": addressId,
        "name": name,
        "phoneNumber": phoneNumber,
        "addressLine1": addressLine1,
        "addressLine2": addressLine2,
        "city": city,
        "state": state,
        "country": country,
        "pinCode": pinCode,
        "isDefault": isDefault,
      };
}

class OrderStatus {
  String? status;
  String? description;
  DateTime? createdAt;
  bool? cancelled;

  OrderStatus({
    this.status,
    this.description,
    this.createdAt,
    this.cancelled,
  });

  factory OrderStatus.fromJson(Map<String, dynamic> json) => OrderStatus(
        status: json["status"],
        description: json["description"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        cancelled: json["cancelled"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "description": description,
        "createdAt": createdAt?.toIso8601String(),
        "cancelled": cancelled,
      };
}

class ProductList {
  int? productId;
  String? productType;
  String? productName;
  int? quantity;
  dynamic rating;
  double? price;
  int? orderId;
  String? image;

  ProductList({
    this.productId,
    this.productType,
    this.productName,
    this.quantity,
    this.rating,
    this.price,
    this.orderId,
    this.image,
  });

  factory ProductList.fromJson(Map<String, dynamic> json) => ProductList(
        productId: json["productId"],
        productType: json["productType"],
        productName: json["productName"],
        quantity: json["quantity"],
        rating: json["rating"],
        price: json["price"]?.toDouble(),
        orderId: json["orderId"],
        image: json["image"],
      );

  Map<String, dynamic> toJson() => {
        "productId": productId,
        "productType": productType,
        "productName": productName,
        "quantity": quantity,
        "rating": rating,
        "price": price,
        "orderId": orderId,
        "image": image,
      };
}
