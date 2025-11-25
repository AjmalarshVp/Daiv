class PujariBookedModel {
  int? bookingId;
  PurohitDetails? purohitDetails;
  String? samagriList;
  String? meetingLink;
  String? contactNumber;
  String? address;
  double? price;
  double? tax;
  double? mudraSavings;
  double? couponDiscount;
  double? platformFee;
  double? totalAmount;
  PujariInvoiceData invoiceData;

  PujariBookedModel({
    this.bookingId,
    this.purohitDetails,
    this.samagriList,
    this.address,
    this.price,
    this.tax,
    this.mudraSavings,
    this.platformFee,
    this.totalAmount,
    this.contactNumber,
    this.couponDiscount,
    this.meetingLink,
    required this.invoiceData,
  });

  factory PujariBookedModel.fromJson(Map<String, dynamic> json) =>
      PujariBookedModel(
        bookingId: json["bookingId"],
        contactNumber: json["contactNumber"],
        couponDiscount: json["couponDiscount"],
        meetingLink: json["meetingLink"],
        purohitDetails: json["purohitDetails"] == null
            ? null
            : PurohitDetails.fromJson(json["purohitDetails"]),
        samagriList: json["samagriList"],
        address: json["address"],
        price: json["price"],
        tax: json["tax"],
        mudraSavings: json["mudraSavings"],
        platformFee: json["platformFee"],
        totalAmount: json["totalAmount"],
        invoiceData: PujariInvoiceData.fromJson(json["invoiceData"]),
      );

  Map<String, dynamic> toJson() => {
        "bookingId": bookingId,
        "couponDiscount": couponDiscount,
        "contactNumber": contactNumber,
        "meetingLink": meetingLink,
        "purohitDetails": purohitDetails?.toJson(),
        "samagriList": samagriList,
        "address": address,
        "price": price,
        "tax": tax,
        "mudraSavings": mudraSavings,
        "platformFee": platformFee,
        "totalAmount": totalAmount,
        "invoiceData": invoiceData?.toJson(),
      };
}

class PurohitDetails {
  int? purohitId;
  String? profilePictureUrl;
  String? name;
  String? samagriStatus;
  DateTime? bookingDate;
  String? bookingTime;
  String? mode;
  String? pujaName;

  PurohitDetails({
    this.purohitId,
    this.profilePictureUrl,
    this.name,
    this.samagriStatus,
    this.bookingDate,
    this.bookingTime,
    this.mode,
    this.pujaName,
  });

  factory PurohitDetails.fromJson(Map<String, dynamic> json) => PurohitDetails(
        purohitId: json["purohitId"],
        profilePictureUrl: json["profilePictureUrl"],
        name: json["name"],
        samagriStatus: json["samagriStatus"],
        bookingDate: json["bookingDate"] == null
            ? null
            : DateTime.parse(json["bookingDate"]),
        bookingTime: json["bookingTime"],
        mode: json["mode"],
        pujaName: json["pujaName"],
      );

  Map<String, dynamic> toJson() => {
        "purohitId": purohitId,
        "profilePictureUrl": profilePictureUrl,
        "name": name,
        "samagriStatus": samagriStatus,
        "bookingDate":
            "${bookingDate!.year.toString().padLeft(4, '0')}-${bookingDate!.month.toString().padLeft(2, '0')}-${bookingDate!.day.toString().padLeft(2, '0')}",
        "bookingTime": bookingTime,
        "mode": mode,
        "pujaName": pujaName,
      };
}

class PujariInvoiceData {
  CustomerData? customerData;
  CashfreeOrderData? cashfreeOrderData;
  PurohitData? purohitData;
  String? orderId;
  String? invoiceNo;
  DateTime? invoiceDate;
  List<PujaItem>? pujaItems;
  double? totalSp;
  double? totalTax;
  double? totalAmount;
  double? convenienceFee;
  double? shippingFee;
  double? coupon;
  double? totalPayableAmount;

  PujariInvoiceData({
    this.customerData,
    this.cashfreeOrderData,
    this.purohitData,
    this.orderId,
    this.invoiceNo,
    this.invoiceDate,
    this.pujaItems,
    this.totalSp,
    this.totalTax,
    this.totalAmount,
    this.convenienceFee,
    this.shippingFee,
    this.coupon,
    this.totalPayableAmount,
  });

  factory PujariInvoiceData.fromJson(Map<String, dynamic> json) =>
      PujariInvoiceData(
        customerData: json["customerData"] == null
            ? null
            : CustomerData.fromJson(json["customerData"]),
        cashfreeOrderData: json["cashfreeOrderData"] == null
            ? null
            : CashfreeOrderData.fromJson(json["cashfreeOrderData"]),
        purohitData: json["purohitData"] == null
            ? null
            : PurohitData.fromJson(json["purohitData"]),
        orderId: json["orderId"],
        invoiceNo: json["invoiceNo"],
        invoiceDate: json["invoiceDate"] == null
            ? null
            : DateTime.parse(json["invoiceDate"]),
        pujaItems: json["pujaItems"] == null
            ? []
            : List<PujaItem>.from(
                json["pujaItems"]!.map((x) => PujaItem.fromJson(x))),
        totalSp: json["totalSp"],
        totalTax: json["totalTax"],
        totalAmount: json["totalAmount"],
        convenienceFee: json["convenienceFee"],
        shippingFee: json["shippingFee"],
        coupon: json["coupon"],
        totalPayableAmount: json["totalPayableAmount"],
      );

  Map<String, dynamic> toJson() => {
        "customerData": customerData?.toJson(),
        "cashfreeOrderData": cashfreeOrderData?.toJson(),
        "purohitData": purohitData?.toJson(),
        "orderId": orderId,
        "invoiceNo": invoiceNo,
        "invoiceDate": invoiceDate?.toIso8601String(),
        "pujaItems": pujaItems == null
            ? []
            : List<dynamic>.from(pujaItems!.map((x) => x.toJson())),
        "totalSp": totalSp,
        "totalTax": totalTax,
        "totalAmount": totalAmount,
        "convenienceFee": convenienceFee,
        "shippingFee": shippingFee,
        "coupon": coupon,
        "totalPayableAmount": totalPayableAmount,
      };
}

class CashfreeOrderData {
  dynamic cartDetails;
  String? cfOrderId;
  DateTime? createdAt;
  CustomerDetails? customerDetails;
  String? entity;
  double? orderAmount;
  String? orderCurrency;
  DateTime? orderExpiryTime;
  String? orderId;
  OrderMeta? orderMeta;
  dynamic orderNote;
  List<dynamic>? orderSplits;
  String? orderStatus;
  dynamic orderTags;
  String? paymentSessionId;
  Products? products;
  dynamic terminalData;

  CashfreeOrderData({
    this.cartDetails,
    this.cfOrderId,
    this.createdAt,
    this.customerDetails,
    this.entity,
    this.orderAmount,
    this.orderCurrency,
    this.orderExpiryTime,
    this.orderId,
    this.orderMeta,
    this.orderNote,
    this.orderSplits,
    this.orderStatus,
    this.orderTags,
    this.paymentSessionId,
    this.products,
    this.terminalData,
  });

  factory CashfreeOrderData.fromJson(Map<String, dynamic> json) =>
      CashfreeOrderData(
        cartDetails: json["cart_details"],
        cfOrderId: json["cf_order_id"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        customerDetails: json["customer_details"] == null
            ? null
            : CustomerDetails.fromJson(json["customer_details"]),
        entity: json["entity"],
        orderAmount: json["order_amount"],
        orderCurrency: json["order_currency"],
        orderExpiryTime: json["order_expiry_time"] == null
            ? null
            : DateTime.parse(json["order_expiry_time"]),
        orderId: json["order_id"],
        orderMeta: json["order_meta"] == null
            ? null
            : OrderMeta.fromJson(json["order_meta"]),
        orderNote: json["order_note"],
        orderSplits: json["order_splits"] == null
            ? []
            : List<dynamic>.from(json["order_splits"]!.map((x) => x)),
        orderStatus: json["order_status"],
        orderTags: json["order_tags"],
        paymentSessionId: json["payment_session_id"],
        products: json["products"] == null
            ? null
            : Products.fromJson(json["products"]),
        terminalData: json["terminal_data"],
      );

  Map<String, dynamic> toJson() => {
        "cart_details": cartDetails,
        "cf_order_id": cfOrderId,
        "created_at": createdAt?.toIso8601String(),
        "customer_details": customerDetails?.toJson(),
        "entity": entity,
        "order_amount": orderAmount,
        "order_currency": orderCurrency,
        "order_expiry_time": orderExpiryTime?.toIso8601String(),
        "order_id": orderId,
        "order_meta": orderMeta?.toJson(),
        "order_note": orderNote,
        "order_splits": orderSplits == null
            ? []
            : List<dynamic>.from(orderSplits!.map((x) => x)),
        "order_status": orderStatus,
        "order_tags": orderTags,
        "payment_session_id": paymentSessionId,
        "products": products?.toJson(),
        "terminal_data": terminalData,
      };
}

class CustomerDetails {
  String? customerId;
  String? customerName;
  String? customerEmail;
  String? customerPhone;
  dynamic customerUid;

  CustomerDetails({
    this.customerId,
    this.customerName,
    this.customerEmail,
    this.customerPhone,
    this.customerUid,
  });

  factory CustomerDetails.fromJson(Map<String, dynamic> json) =>
      CustomerDetails(
        customerId: json["customer_id"],
        customerName: json["customer_name"],
        customerEmail: json["customer_email"],
        customerPhone: json["customer_phone"],
        customerUid: json["customer_uid"],
      );

  Map<String, dynamic> toJson() => {
        "customer_id": customerId,
        "customer_name": customerName,
        "customer_email": customerEmail,
        "customer_phone": customerPhone,
        "customer_uid": customerUid,
      };
}

class OrderMeta {
  String? notifyUrl;
  dynamic paymentMethods;
  dynamic paymentMethodsFilters;
  String? returnUrl;

  OrderMeta({
    this.notifyUrl,
    this.paymentMethods,
    this.paymentMethodsFilters,
    this.returnUrl,
  });

  factory OrderMeta.fromJson(Map<String, dynamic> json) => OrderMeta(
        notifyUrl: json["notify_url"],
        paymentMethods: json["payment_methods"],
        paymentMethodsFilters: json["payment_methods_filters"],
        returnUrl: json["return_url"],
      );

  Map<String, dynamic> toJson() => {
        "notify_url": notifyUrl,
        "payment_methods": paymentMethods,
        "payment_methods_filters": paymentMethodsFilters,
        "return_url": returnUrl,
      };
}

class Products {
  OneClickCheckout? oneClickCheckout;
  OneClickCheckout? verifyPay;

  Products({
    this.oneClickCheckout,
    this.verifyPay,
  });

  factory Products.fromJson(Map<String, dynamic> json) => Products(
        oneClickCheckout: json["one_click_checkout"] == null
            ? null
            : OneClickCheckout.fromJson(json["one_click_checkout"]),
        verifyPay: json["verify_pay"] == null
            ? null
            : OneClickCheckout.fromJson(json["verify_pay"]),
      );

  Map<String, dynamic> toJson() => {
        "one_click_checkout": oneClickCheckout?.toJson(),
        "verify_pay": verifyPay?.toJson(),
      };
}

class OneClickCheckout {
  bool? enabled;
  List<dynamic>? conditions;

  OneClickCheckout({
    this.enabled,
    this.conditions,
  });

  factory OneClickCheckout.fromJson(Map<String, dynamic> json) =>
      OneClickCheckout(
        enabled: json["enabled"],
        conditions: json["conditions"] == null
            ? []
            : List<dynamic>.from(json["conditions"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "enabled": enabled,
        "conditions": conditions == null
            ? []
            : List<dynamic>.from(conditions!.map((x) => x)),
      };
}

class CustomerData {
  int? userId;
  String? name;
  String? countryCode;
  String? phoneNumber;
  String? shippingAddress;
  dynamic gstNo;

  CustomerData({
    this.userId,
    this.name,
    this.countryCode,
    this.phoneNumber,
    this.shippingAddress,
    this.gstNo,
  });

  factory CustomerData.fromJson(Map<String, dynamic> json) => CustomerData(
        userId: json["userId"],
        name: json["name"],
        countryCode: json["countryCode"],
        phoneNumber: json["phoneNumber"],
        shippingAddress: json["shippingAddress"],
        gstNo: json["gstNo"],
      );

  Map<String, dynamic> toJson() => {
        "userId": userId,
        "name": name,
        "countryCode": countryCode,
        "phoneNumber": phoneNumber,
        "shippingAddress": shippingAddress,
        "gstNo": gstNo,
      };
}

class PujaItem {
  String? pujaName;
  dynamic hsn;
  int? quantity;
  double? mrp;
  double? discountPercentage;
  double? sellingPrice;
  double? tax;
  double? totalAmount;

  PujaItem({
    this.pujaName,
    this.hsn,
    this.quantity,
    this.mrp,
    this.discountPercentage,
    this.sellingPrice,
    this.tax,
    this.totalAmount,
  });

  factory PujaItem.fromJson(Map<String, dynamic> json) => PujaItem(
        pujaName: json["pujaName"],
        hsn: json["hsn"],
        quantity: json["quantity"],
        mrp: json["mrp"],
        discountPercentage: json["discountPercentage"],
        sellingPrice: json["sellingPrice"],
        tax: json["tax"],
        totalAmount: json["totalAmount"],
      );

  Map<String, dynamic> toJson() => {
        "pujaName": pujaName,
        "hsn": hsn,
        "quantity": quantity,
        "mrp": mrp,
        "discountPercentage": discountPercentage,
        "sellingPrice": sellingPrice,
        "tax": tax,
        "totalAmount": totalAmount,
      };
}

class PurohitData {
  int? purohitId;
  String? purohitName;
  String? address;
  String? phoneNumber;
  String? email;
  dynamic panNo;
  dynamic gstNo;

  PurohitData({
    this.purohitId,
    this.purohitName,
    this.address,
    this.phoneNumber,
    this.email,
    this.panNo,
    this.gstNo,
  });

  factory PurohitData.fromJson(Map<String, dynamic> json) => PurohitData(
        purohitId: json["purohitId"],
        purohitName: json["purohitName"],
        address: json["address"],
        phoneNumber: json["phoneNumber"],
        email: json["email"],
        panNo: json["panNo"],
        gstNo: json["gstNo"],
      );

  Map<String, dynamic> toJson() => {
        "purohitId": purohitId,
        "purohitName": purohitName,
        "address": address,
        "phoneNumber": phoneNumber,
        "email": email,
        "panNo": panNo,
        "gstNo": gstNo,
      };
}
