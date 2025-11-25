class PujaOrderDetails {
  int? bookingId;
  int? pujaParentId;
  String? pujaTitle;
  String? pujaThumbnail;
  String? availabilityMode;
  String? pujaType;
  int? noOfMembers;
  bool cancelled;
  InvoiceData invoiceData;

  DateTime? pujaStartDate;
  DateTime? pujaEndDate;
  double? paidAmount;
  DateTime? bookingDate;
  String? daivContactNumber;

  String? whatsappLink;

  List<SpecialPujaBookingStatue>? specialPujaBookingStatues;
  String? bookingAddress;
  List<Attendee>? attendees;

  PujaOrderDetails({
    this.bookingId,
    this.pujaParentId,
    this.pujaTitle,
    this.pujaThumbnail,
    this.availabilityMode,
    this.pujaType,
    this.noOfMembers,
    this.pujaStartDate,
    this.pujaEndDate,
    this.paidAmount,
    this.bookingDate,
    this.daivContactNumber,
    this.whatsappLink,
    this.specialPujaBookingStatues,
    this.bookingAddress,
    this.attendees,
    required this.cancelled,
    required this.invoiceData,
  });

  factory PujaOrderDetails.fromJson(Map<String, dynamic> json) =>
      PujaOrderDetails(
        invoiceData: InvoiceData.fromJson(json["invoiceData"]),
        bookingId: json["bookingId"],
        pujaParentId: json["pujaParentId"],
        pujaTitle: json["pujaTitle"],
        cancelled: json["cancelled"],
        pujaThumbnail: json["pujaThumbnail"],
        availabilityMode: json["availabilityMode"],
        pujaType: json["pujaType"],
        noOfMembers: json["noOfMembers"],
        pujaStartDate: json["pujaStartDate"] == null
            ? null
            : DateTime.parse(json["pujaStartDate"]),
        pujaEndDate: json["pujaEndDate"] == null
            ? null
            : DateTime.parse(json["pujaEndDate"]),
        paidAmount: json["paidAmount"],
        bookingDate: json["bookingDate"] == null
            ? null
            : DateTime.parse(json["bookingDate"]),
        daivContactNumber: json["daivContactNumber"],
        whatsappLink: json["whatsappLink"],
        specialPujaBookingStatues: json["specialPujaBookingStatues"] == null
            ? []
            : List<SpecialPujaBookingStatue>.from(
                json["specialPujaBookingStatues"]!
                    .map((x) => SpecialPujaBookingStatue.fromJson(x))),
        bookingAddress: json["bookingAddress"],
        attendees: json["attendees"] == null
            ? []
            : List<Attendee>.from(
                json["attendees"]!.map((x) => Attendee.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "invoiceData": invoiceData?.toJson(),
        "bookingId": bookingId,
        "cancelled": cancelled,
        "pujaParentId": pujaParentId,
        "pujaTitle": pujaTitle,
        "pujaThumbnail": pujaThumbnail,
        "availabilityMode": availabilityMode,
        "pujaType": pujaType,
        "noOfMembers": noOfMembers,
        "pujaStartDate":
            "${pujaStartDate!.year.toString().padLeft(4, '0')}-${pujaStartDate!.month.toString().padLeft(2, '0')}-${pujaStartDate!.day.toString().padLeft(2, '0')}",
        "pujaEndDate":
            "${pujaEndDate!.year.toString().padLeft(4, '0')}-${pujaEndDate!.month.toString().padLeft(2, '0')}-${pujaEndDate!.day.toString().padLeft(2, '0')}",
        "paidAmount": paidAmount,
        "bookingDate":
            "${bookingDate!.year.toString().padLeft(4, '0')}-${bookingDate!.month.toString().padLeft(2, '0')}-${bookingDate!.day.toString().padLeft(2, '0')}",
        "daivContactNumber": daivContactNumber,
        "whatsappLink": whatsappLink,
        "specialPujaBookingStatues": specialPujaBookingStatues == null
            ? []
            : List<dynamic>.from(
                specialPujaBookingStatues!.map((x) => x.toJson())),
        "bookingAddress": bookingAddress,
        "attendees": attendees == null
            ? []
            : List<dynamic>.from(attendees!.map((x) => x.toJson())),
      };
}

class Attendee {
  int? id;
  String? name;
  String? gotra;
  String? rashi;
  String? nakshatra;

  Attendee({
    this.id,
    this.name,
    this.gotra,
    this.rashi,
    this.nakshatra,
  });

  factory Attendee.fromJson(Map<String, dynamic> json) => Attendee(
        id: json["id"],
        name: json["name"],
        gotra: json["gotra"],
        rashi: json["rashi"],
        nakshatra: json["nakshatra"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "gotra": gotra,
        "rashi": rashi,
        "nakshatra": nakshatra,
      };
}

class SpecialPujaBookingStatue {
  String? bookingStatus;
  bool? currentStatus;
  DateTime? date;

  SpecialPujaBookingStatue({
    this.bookingStatus,
    this.currentStatus,
    this.date,
  });

  factory SpecialPujaBookingStatue.fromJson(Map<String, dynamic> json) =>
      SpecialPujaBookingStatue(
        bookingStatus: json["bookingStatus"],
        currentStatus: json["currentStatus"],
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
      );

  Map<String, dynamic> toJson() => {
        "bookingStatus": bookingStatus,
        "currentStatus": currentStatus,
        "date":
            "${date!.year.toString().padLeft(4, '0')}-${date!.month.toString().padLeft(2, '0')}-${date!.day.toString().padLeft(2, '0')}",
      };
}

class InvoiceData {
  CustomerData? customerData;
  CashfreeOrderData? cashfreeOrderData;
  dynamic orderId;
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
  String? note;

  InvoiceData({
    this.customerData,
    this.cashfreeOrderData,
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
    this.note,
  });

  factory InvoiceData.fromJson(Map<String, dynamic> json) => InvoiceData(
        customerData: json["customerData"] == null
            ? null
            : CustomerData.fromJson(json["customerData"]),
        cashfreeOrderData: json["cashfreeOrderData"] == null
            ? null
            : CashfreeOrderData.fromJson(json["cashfreeOrderData"]),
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
        note: json["note"],
      );

  Map<String, dynamic> toJson() => {
        "customerData": customerData?.toJson(),
        "cashfreeOrderData": cashfreeOrderData?.toJson(),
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
        "note": note,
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
  dynamic shippingAddress;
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
  int? parentId;
  String? pujaTitle;
  String? pujaDescription;
  DateTime? startDate;
  DateTime? endDate;
  String? availabilityMode;
  int? noOfMembers;
  String? pujaType;
  double? mrp;
  double? discountPercentage;
  double? sellingPrice;
  double? tax;
  double? totalAmount;

  PujaItem({
    this.parentId,
    this.pujaTitle,
    this.pujaDescription,
    this.startDate,
    this.endDate,
    this.availabilityMode,
    this.noOfMembers,
    this.pujaType,
    this.mrp,
    this.discountPercentage,
    this.sellingPrice,
    this.tax,
    this.totalAmount,
  });

  factory PujaItem.fromJson(Map<String, dynamic> json) => PujaItem(
        parentId: json["parentId"],
        pujaTitle: json["pujaTitle"],
        pujaDescription: json["pujaDescription"],
        startDate: json["startDate"] == null
            ? null
            : DateTime.parse(json["startDate"]),
        endDate:
            json["endDate"] == null ? null : DateTime.parse(json["endDate"]),
        availabilityMode: json["availabilityMode"],
        noOfMembers: json["noOfMembers"],
        pujaType: json["pujaType"],
        mrp: json["mrp"],
        discountPercentage: json["discountPercentage"],
        sellingPrice: json["sellingPrice"],
        tax: json["tax"],
        totalAmount: json["totalAmount"],
      );

  Map<String, dynamic> toJson() => {
        "parentId": parentId,
        "pujaTitle": pujaTitle,
        "pujaDescription": pujaDescription,
        "startDate":
            "${startDate!.year.toString().padLeft(4, '0')}-${startDate!.month.toString().padLeft(2, '0')}-${startDate!.day.toString().padLeft(2, '0')}",
        "endDate":
            "${endDate!.year.toString().padLeft(4, '0')}-${endDate!.month.toString().padLeft(2, '0')}-${endDate!.day.toString().padLeft(2, '0')}",
        "availabilityMode": availabilityMode,
        "noOfMembers": noOfMembers,
        "pujaType": pujaType,
        "mrp": mrp,
        "discountPercentage": discountPercentage,
        "sellingPrice": sellingPrice,
        "tax": tax,
        "totalAmount": totalAmount,
      };
}
