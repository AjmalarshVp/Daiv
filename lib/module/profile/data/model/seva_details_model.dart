class OrderDetails {
  TempleDetails? templeDetails;
  List<BookingStatus>? bookingStatuses;
  List<SevaParticipant>? sevaParticipants;
  num? itemTotal;
  num? tax;
  num? mudraSavings;
  num? platformFee;
  num? totalAmount;
  SevaInvoice invoice;

  OrderDetails({
    this.templeDetails,
    this.bookingStatuses,
    this.sevaParticipants,
    this.itemTotal,
    this.tax,
    this.mudraSavings,
    this.platformFee,
    this.totalAmount,
    required this.invoice,
  });

  factory OrderDetails.fromJson(Map<String, dynamic> json) => OrderDetails(
        templeDetails: json["templeDetails"] == null
            ? null
            : TempleDetails.fromJson(json["templeDetails"]),
        bookingStatuses: json["bookingStatuses"] == null
            ? []
            : List<BookingStatus>.from(
                json["bookingStatuses"]!.map((x) => BookingStatus.fromJson(x))),
        sevaParticipants: json["sevaParticipants"] == null
            ? []
            : List<SevaParticipant>.from(json["sevaParticipants"]!
                .map((x) => SevaParticipant.fromJson(x))),
        itemTotal: json["itemTotal"],
        tax: json["tax"],
        mudraSavings: json["mudraSavings"],
        platformFee: json["platformFee"],
        totalAmount: json["totalAmount"],
        invoice: SevaInvoice.fromJson(json["invoice"]),
      );

  Map<String, dynamic> toJson() => {
        "templeDetails": templeDetails?.toJson(),
        "bookingStatuses": bookingStatuses == null
            ? []
            : List<dynamic>.from(bookingStatuses!.map((x) => x.toJson())),
        "sevaParticipants": sevaParticipants == null
            ? []
            : List<dynamic>.from(sevaParticipants!.map((x) => x.toJson())),
        "itemTotal": itemTotal,
        "tax": tax,
        "mudraSavings": mudraSavings,
        "platformFee": platformFee,
        "totalAmount": totalAmount,
        "invoice": invoice?.toJson(),
      };
}

class BookingStatus {
  String? status;
  DateTime? date;

  BookingStatus({
    this.status,
    this.date,
  });

  factory BookingStatus.fromJson(Map<String, dynamic> json) => BookingStatus(
        status: json["status"],
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "date": date?.toIso8601String(),
      };
}

class SevaParticipant {
  String? name;
  String? gotra;
  String? rashi;
  String? nakshatra;

  SevaParticipant({
    this.name,
    this.gotra,
    this.rashi,
    this.nakshatra,
  });

  factory SevaParticipant.fromJson(Map<String, dynamic> json) =>
      SevaParticipant(
        name: json["name"],
        gotra: json["gotra"],
        rashi: json["rashi"],
        nakshatra: json["nakshatra"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "gotra": gotra,
        "rashi": rashi,
        "nakshatra": nakshatra,
      };
}

class TempleDetails {
  int? sevaOrderId;
  int? templeId;
  String? templePhoto;
  String? templeName;
  String? sevaName;
  String? benefits;

  TempleDetails({
    this.sevaOrderId,
    this.templeId,
    this.templePhoto,
    this.templeName,
    this.sevaName,
    this.benefits,
  });

  factory TempleDetails.fromJson(Map<String, dynamic> json) => TempleDetails(
        sevaOrderId: json["sevaOrderId"],
        templeId: json["templeId"],
        templePhoto: json["templePhoto"],
        templeName: json["templeName"],
        sevaName: json["sevaName"],
        benefits: json["benefits"],
      );

  Map<String, dynamic> toJson() => {
        "sevaOrderId": sevaOrderId,
        "templeId": templeId,
        "templePhoto": templePhoto,
        "templeName": templeName,
        "sevaName": sevaName,
        "benefits": benefits,
      };
}

class SevaInvoice {
  String? invoiceId;
  String? orderId;
  CashfreeOrderData? cashfreeOrderData;
  List<ProductInvoiceDetail>? productInvoiceDetails;
  TempleDetailsResponse? templeDetailsResponse;
  double? grandTotalAmount;
  double? convenienceFee;
  double? totalTaxAmount;
  double? subTotal;
  int? totalQuantity;
  double? totalCgst;
  double? totalSgst;
  double? totalIgst;
  double? shippingPrice;
  double? coupon;
  String? note;

  SevaInvoice({
    this.invoiceId,
    this.orderId,
    this.cashfreeOrderData,
    this.productInvoiceDetails,
    this.templeDetailsResponse,
    this.grandTotalAmount,
    this.totalTaxAmount,
    this.subTotal,
    this.totalQuantity,
    this.totalCgst,
    this.totalSgst,
    this.totalIgst,
    this.shippingPrice,
    this.coupon,
    this.note,
    this.convenienceFee,
  });

  factory SevaInvoice.fromJson(Map<String, dynamic> json) => SevaInvoice(
        invoiceId: json["invoiceId"],
        orderId: json["orderId"],
        cashfreeOrderData: json["cashfreeOrderData"] == null
            ? null
            : CashfreeOrderData.fromJson(json["cashfreeOrderData"]),
        productInvoiceDetails: json["productInvoiceDetails"] == null
            ? []
            : List<ProductInvoiceDetail>.from(json["productInvoiceDetails"]!
                .map((x) => ProductInvoiceDetail.fromJson(x))),
        templeDetailsResponse: json["templeDetailsResponse"] == null
            ? null
            : TempleDetailsResponse.fromJson(json["templeDetailsResponse"]),
        grandTotalAmount: json["grandTotalAmount"],
        totalTaxAmount: json["totalTaxAmount"],
        subTotal: json["subTotal"],
        totalQuantity: json["totalQuantity"],
        totalCgst: json["totalCgst"],
        totalSgst: json["totalSgst"],
        totalIgst: json["totalIgst"],
        shippingPrice: json["shippingPrice"],
        coupon: json["coupon"],
        convenienceFee: json["convenienceFee"],
        note: json["note"],
      );

  Map<String, dynamic> toJson() => {
        "invoiceId": invoiceId,
        "orderId": orderId,
        "cashfreeOrderData": cashfreeOrderData?.toJson(),
        "productInvoiceDetails": productInvoiceDetails == null
            ? []
            : List<dynamic>.from(productInvoiceDetails!.map((x) => x.toJson())),
        "templeDetailsResponse": templeDetailsResponse?.toJson(),
        "grandTotalAmount": grandTotalAmount,
        "totalTaxAmount": totalTaxAmount,
        "subTotal": subTotal,
        "totalQuantity": totalQuantity,
        "totalCgst": totalCgst,
        "totalSgst": totalSgst,
        "totalIgst": totalIgst,
        "shippingPrice": shippingPrice,
        "coupon": coupon,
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

class ProductInvoiceDetail {
  int? id;
  String? sewaName;
  int? quantity;
  double? price;
  double? discount;
  dynamic sku;
  dynamic hsn;
  dynamic gst;
  double? tax;
  double? totalAmount;
  double? sellingPrice;
  double? cgst;
  double? sgst;
  double? igst;

  ProductInvoiceDetail({
    this.id,
    this.sewaName,
    this.quantity,
    this.price,
    this.discount,
    this.sku,
    this.hsn,
    this.gst,
    this.tax,
    this.totalAmount,
    this.sellingPrice,
    this.cgst,
    this.sgst,
    this.igst,
  });

  factory ProductInvoiceDetail.fromJson(Map<String, dynamic> json) =>
      ProductInvoiceDetail(
        id: json["id"],
        sewaName: json["sewaName"],
        quantity: json["quantity"],
        price: json["price"],
        discount: json["discount"],
        sku: json["sku"],
        hsn: json["hsn"],
        gst: json["gst"],
        tax: json["tax"],
        totalAmount: json["totalAmount"],
        sellingPrice: json["sellingPrice"],
        cgst: json["cgst"],
        sgst: json["sgst"],
        igst: json["igst"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "sewaName": sewaName,
        "quantity": quantity,
        "price": price,
        "discount": discount,
        "sku": sku,
        "hsn": hsn,
        "gst": gst,
        "tax": tax,
        "totalAmount": totalAmount,
        "sellingPrice": sellingPrice,
        "cgst": cgst,
        "sgst": sgst,
        "igst": igst,
      };
}

class TempleDetailsResponse {
  int? id;
  String? templeName;
  String? address;
  String? country;
  String? state;
  String? city;
  String? pinCode;
  String? templePhoneNumber;
  dynamic panNumber;
  String? templeEmail;
  String? templeWebsite;
  dynamic gstNumber;

  TempleDetailsResponse({
    this.id,
    this.templeName,
    this.address,
    this.country,
    this.state,
    this.city,
    this.pinCode,
    this.templePhoneNumber,
    this.panNumber,
    this.templeEmail,
    this.templeWebsite,
    this.gstNumber,
  });

  factory TempleDetailsResponse.fromJson(Map<String, dynamic> json) =>
      TempleDetailsResponse(
        id: json["id"],
        templeName: json["templeName"],
        address: json["address"],
        country: json["country"],
        state: json["state"],
        city: json["city"],
        pinCode: json["pinCode"],
        templePhoneNumber: json["templePhoneNumber"],
        panNumber: json["panNumber"],
        templeEmail: json["templeEmail"],
        templeWebsite: json["templeWebsite"],
        gstNumber: json["gstNumber"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "templeName": templeName,
        "address": address,
        "country": country,
        "state": state,
        "city": city,
        "pinCode": pinCode,
        "templePhoneNumber": templePhoneNumber,
        "panNumber": panNumber,
        "templeEmail": templeEmail,
        "templeWebsite": templeWebsite,
        "gstNumber": gstNumber,
      };
}
