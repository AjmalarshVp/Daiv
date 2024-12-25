class CartModel {
  final List<CartItem> cartItems;
  final num totalCartPrice;

  CartModel({
    required this.cartItems,
    required this.totalCartPrice,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) => CartModel(
        cartItems: List<CartItem>.from(
            json["cartItems"].map((x) => CartItem.fromJson(x))),
        totalCartPrice: json["totalCartPrice"],
      );
}

class CartItem {
  final int cartItemId;
  final int productId;
  final String productName;
  final String image;
  final int quantity;
  final num price;
  final num discount;
  final Variant? variant;
  final num finalPrice;

  CartItem({
    required this.cartItemId,
    required this.productId,
    required this.productName,
    required this.image,
    required this.quantity,
    required this.price,
    required this.discount,
    required this.variant,
    required this.finalPrice,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) => CartItem(
        cartItemId: json["cartItemId"],
        productId: json["productId"],
        productName: json["productName"],
        image: json["image"],
        quantity: json["quantity"],
        price: json["price"],
        discount: json["discount"],
        variant:
            json["variant"] != null ? Variant.fromJson(json["variant"]) : null,
        finalPrice: json["finalPrice"],
      );
}

class Variant {
  final int variantId;
  final String? colorCode;
  final String? colorName;
  final String? sizeCode;
  final num? size;
  final String? sizeUnit;
  final num additionalPrice;
  final num discount;

  Variant({
    required this.variantId,
    required this.colorCode,
    required this.colorName,
    required this.sizeCode,
    required this.size,
    required this.sizeUnit,
    required this.additionalPrice,
    required this.discount,
  });

  factory Variant.fromJson(Map<String, dynamic> json) => Variant(
        variantId: json["variantId"],
        colorCode: json["colorCode"],
        colorName: json["colorName"],
        sizeCode: json["sizeCode"],
        size: json["size"],
        sizeUnit: json["sizeUnit"],
        additionalPrice: json["additionalPrice"],
        discount: json["discount"],
      );
}
