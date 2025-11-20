class VerifyPaymentModel {
  String orderId;
  String orderStatus;
  String orderAmount;
  String orderCurrency;
  String paymentSessionId;
  OrderMeta orderMeta;

  VerifyPaymentModel({
    required this.orderId,
    required this.orderStatus,
    required this.orderAmount,
    required this.orderCurrency,
    required this.paymentSessionId,
    required this.orderMeta,
  });

  factory VerifyPaymentModel.fromJson(Map<String, dynamic> json) =>
      VerifyPaymentModel(
        orderId: json["order_id"],
        orderStatus: json["order_status"],
        orderAmount: json["order_amount"],
        orderCurrency: json["order_currency"],
        paymentSessionId: json["payment_session_id"],
        orderMeta: OrderMeta.fromJson(json["order_meta"]),
      );

  Map<String, dynamic> toJson() => {
        "order_id": orderId,
        "order_status": orderStatus,
        "order_amount": orderAmount,
        "order_currency": orderCurrency,
        "payment_session_id": paymentSessionId,
        "order_meta": orderMeta.toJson(),
      };
}

class OrderMeta {
  dynamic paymentMethods;

  OrderMeta({
    required this.paymentMethods,
  });

  factory OrderMeta.fromJson(Map<String, dynamic> json) => OrderMeta(
        paymentMethods: json["payment_methods"],
      );

  Map<String, dynamic> toJson() => {
        "payment_methods": paymentMethods,
      };
}
