class CartModel {
  final List<CartItem> cartItems;
  final num? totalCartPrice;
  final double? couponDiscount;
  final double? tax;
  final double? mudraSavings;
  final double? platformFee;
  final double? totalAmount;
  final int? cartId;

  CartModel(
      {required this.cartItems,
      this.totalCartPrice,
      this.couponDiscount,
      this.tax,
      this.mudraSavings,
      this.platformFee,
      this.totalAmount,
      this.cartId});

  factory CartModel.fromJson(Map<String, dynamic> json) => CartModel(
        cartItems: List<CartItem>.from(
            json["cartItems"].map((x) => CartItem.fromJson(x))),
        totalCartPrice: json["totalCartPrice"],
        couponDiscount: json["couponDiscount"],
        tax: json["tax"],
        mudraSavings: json["mudraSavings"],
        platformFee: json["platformFee"],
        totalAmount: json["totalAmount"],
        cartId: json["cartId"],
      );
}

class CartItem {
  final int cartItemId;
  final int productId;
  final String productName;
  final String image;
  final int quantity;
  final num price;
  final num sellingPrice;
  final num finalPrice;
  final String productType;
  final double taxPriceForEachUnit;
  final num availableStock;

  CartItem(
      {required this.cartItemId,
      required this.productId,
      required this.productName,
      required this.image,
      required this.quantity,
      required this.price,
      required this.sellingPrice,
      required this.finalPrice,
      required this.productType,
      required this.taxPriceForEachUnit,
      required this.availableStock});

  factory CartItem.fromJson(Map<String, dynamic> json) => CartItem(
        cartItemId: json["cartItemId"],
        productId: json["productId"],
        productName: json["productName"],
        image: json["image"],
        quantity: json["quantity"],
        price: json["price"],
        sellingPrice: json["sellingPrice"],
        finalPrice: json["finalPrice"],
        productType: json["productType"],
        taxPriceForEachUnit: json["taxPriceForEachUnit"],
        availableStock: json["availableStock"],
      );
}
