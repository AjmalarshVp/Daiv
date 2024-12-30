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
  final num sellingPrice;
  final num finalPrice;

  CartItem({
    required this.cartItemId,
    required this.productId,
    required this.productName,
    required this.image,
    required this.quantity,
    required this.price,
    required this.sellingPrice,
    required this.finalPrice,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) => CartItem(
        cartItemId: json["cartItemId"],
        productId: json["productId"],
        productName: json["productName"],
        image: json["image"],
        quantity: json["quantity"],
        price: json["price"],
        sellingPrice: json["sellingPrice"],
        finalPrice: json["finalPrice"],
      );
}
