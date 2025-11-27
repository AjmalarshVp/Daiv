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
  List<ProductsInvoice> invoices;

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
    required this.invoices,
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
        invoices: json["invoices"] == null
            ? []
            : List<ProductsInvoice>.from(
                json["invoices"]!.map((x) => ProductsInvoice.fromJson(x))),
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
        "invoices": invoices == null
            ? []
            : List<ProductsInvoice>.from(invoices!.map((x) => x.toJson())),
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
        rating: json["rating"] ?? 0.0,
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

class FeedbackProductQuery{
  int? productId;
  String? productType;
  int? raiting;
  String? comments;
  FeedbackProductQuery({this.productId,this.comments,this.productType,this.raiting});
}

class ProductsInvoice {
  int? paymentId;
  int? sellerId;
  String? sellerName;
  String? sellerAddress;
  String? sellerPhoneNumber;
  String? sellerEmail;
  String? sellerPan;
  String? sellerGst;
  String? invoiceId;
  int? userId;
  String? userName;
  UserAddress? userAddress;
  String? countryCode;
  String? userPhoneNumber;
  String? userEmail;
  String? userPan;
  String? userGst;
  String? orderId;
  DateTime? orderDate;
  List<ProductInvoice>? productInvoice;
  double? subTotalSellingPrice;
  double? subTotalTaxAmount;
  double? subTotalTotalAmount;
  double? convenienceFee;
  double? totalShippingFee;
  double? coupon;
  double? totalPayableAmount;
  String? note;

  ProductsInvoice({
    this.paymentId,
    this.sellerId,
    this.sellerName,
    this.sellerAddress,
    this.sellerPhoneNumber,
    this.sellerEmail,
    this.sellerPan,
    this.invoiceId,
    this.sellerGst,
    this.userId,
    this.userName,
    this.userAddress,
    this.countryCode,
    this.userPhoneNumber,
    this.userEmail,
    this.userPan,
    this.userGst,
    this.orderId,
    this.orderDate,
    this.productInvoice,
    this.subTotalSellingPrice,
    this.subTotalTaxAmount,
    this.subTotalTotalAmount,
    this.convenienceFee,
    this.totalShippingFee,
    this.coupon,
    this.totalPayableAmount,
    this.note,
  });

  factory ProductsInvoice.fromJson(Map<String, dynamic> json) =>
      ProductsInvoice(
        paymentId: json["paymentId"],
        sellerId: json["sellerId"],
        sellerName: json["sellerName"],
        sellerAddress: json["sellerAddress"],
        sellerPhoneNumber: json["sellerPhoneNumber"],
        sellerEmail: json["sellerEmail"],
        sellerPan: json["sellerPan"],
        sellerGst: json["sellerGST"],
        userId: json["userId"],
        invoiceId: json["invoiceId"],
        userName: json["userName"],
        userAddress: json["userAddress"] == null
            ? null
            : UserAddress.fromJson(json["userAddress"]),
        countryCode: json["countryCode"],
        userPhoneNumber: json["userPhoneNumber"],
        userEmail: json["userEmail"],
        userPan: json["userPan"],
        userGst: json["userGST"],
        orderId: json["orderId"],
        orderDate: json["orderDate"] == null
            ? null
            : DateTime.parse(json["orderDate"]),
        productInvoice: json["productInvoice"] == null
            ? []
            : List<ProductInvoice>.from(
                json["productInvoice"]!.map((x) => ProductInvoice.fromJson(x))),
        subTotalSellingPrice: json["subTotalSellingPrice"],
        subTotalTaxAmount: json["subTotalTaxAmount"]?.toDouble(),
        subTotalTotalAmount: json["subTotalTotalAmount"]?.toDouble(),
        convenienceFee: json["convenienceFee"],
        totalShippingFee: json["totalShippingFee"],
        coupon: json["coupon"],
        totalPayableAmount: json["totalPayableAmount"]?.toDouble(),
        note: json["note"],
      );

  Map<String, dynamic> toJson() => {
        "paymentId": paymentId,
        "sellerId": sellerId,
        "sellerName": sellerName,
        "sellerAddress": sellerAddress,
        "sellerPhoneNumber": sellerPhoneNumber,
        "sellerEmail": sellerEmail,
        "sellerPan": sellerPan,
        "sellerGST": sellerGst,
        "invoiceId": invoiceId,
        "userId": userId,
        "userName": userName,
        "userAddress": userAddress?.toJson(),
        "countryCode": countryCode,
        "userPhoneNumber": userPhoneNumber,
        "userEmail": userEmail,
        "userPan": userPan,
        "userGST": userGst,
        "orderId": orderId,
        "orderDate":
            "${orderDate!.year.toString().padLeft(4, '0')}-${orderDate!.month.toString().padLeft(2, '0')}-${orderDate!.day.toString().padLeft(2, '0')}",
        "productInvoice": productInvoice == null
            ? []
            : List<dynamic>.from(productInvoice!.map((x) => x.toJson())),
        "subTotalSellingPrice": subTotalSellingPrice,
        "subTotalTaxAmount": subTotalTaxAmount,
        "subTotalTotalAmount": subTotalTotalAmount,
        "convenienceFee": convenienceFee,
        "totalShippingFee": totalShippingFee,
        "coupon": coupon,
        "totalPayableAmount": totalPayableAmount,
        "note": note,
      };
}

class ProductInvoice {
  int? productId;
  String? productName;
  String? productType;
  String? sku;
  String? hsn;
  int? quantity;
  double? mrp;
  double? discountPercentage;
  double? sellingPrice;
  double? taxAmount;
  double? taxPercentage;
  double? totalAmount;
  double? shippingFee;

  ProductInvoice({
    this.productId,
    this.productName,
    this.productType,
    this.sku,
    this.hsn,
    this.quantity,
    this.mrp,
    this.discountPercentage,
    this.sellingPrice,
    this.taxAmount,
    this.taxPercentage,
    this.totalAmount,
    this.shippingFee,
  });

  factory ProductInvoice.fromJson(Map<String, dynamic> json) => ProductInvoice(
        productId: json["productId"],
        productName: json["productName"],
        productType: json["productType"],
        sku: json["sku"],
        hsn: json["hsn"],
        quantity: json["quantity"],
        mrp: json["mrp"],
        discountPercentage: json["discountPercentage"],
        sellingPrice: json["sellingPrice"],
        taxAmount: json["taxAmount"]?.toDouble(),
        taxPercentage: json["taxPercentage"],
        totalAmount: json["totalAmount"]?.toDouble(),
        shippingFee: json["shippingFee"],
      );

  Map<String, dynamic> toJson() => {
        "productId": productId,
        "productName": productName,
        "productType": productType,
        "sku": sku,
        "hsn": hsn,
        "quantity": quantity,
        "mrp": mrp,
        "discountPercentage": discountPercentage,
        "sellingPrice": sellingPrice,
        "taxAmount": taxAmount,
        "taxPercentage": taxPercentage,
        "totalAmount": totalAmount,
        "shippingFee": shippingFee,
      };
}

class UserAddress {
  int? addressId;
  int? userId;
  String? name;
  String? phoneNumber;
  String? addressLine1;
  String? addressLine2;
  String? city;
  String? state;
  String? country;
  String? pinCode;
  bool? isDefault;
  DateTime? createdAt;
  DateTime? updatedAt;
  bool? deleted;

  UserAddress({
    this.addressId,
    this.userId,
    this.name,
    this.phoneNumber,
    this.addressLine1,
    this.addressLine2,
    this.city,
    this.state,
    this.country,
    this.pinCode,
    this.isDefault,
    this.createdAt,
    this.updatedAt,
    this.deleted,
  });

  factory UserAddress.fromJson(Map<String, dynamic> json) => UserAddress(
        addressId: json["addressId"],
        userId: json["userId"],
        name: json["name"],
        phoneNumber: json["phoneNumber"],
        addressLine1: json["addressLine1"],
        addressLine2: json["addressLine2"],
        city: json["city"],
        state: json["state"],
        country: json["country"],
        pinCode: json["pinCode"],
        isDefault: json["isDefault"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        deleted: json["deleted"],
      );

  Map<String, dynamic> toJson() => {
        "addressId": addressId,
        "userId": userId,
        "name": name,
        "phoneNumber": phoneNumber,
        "addressLine1": addressLine1,
        "addressLine2": addressLine2,
        "city": city,
        "state": state,
        "country": country,
        "pinCode": pinCode,
        "isDefault": isDefault,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "deleted": deleted,
      };
}
