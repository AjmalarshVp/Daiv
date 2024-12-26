class AddToCartModel {
  final int quantity;
  final int productId;

  AddToCartModel({
    required this.quantity,
    required this.productId,
  });

  Map<String, dynamic> toJson() => {
        "quantity": quantity,
        "productId": productId,
      };
}
