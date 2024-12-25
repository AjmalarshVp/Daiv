class AddToCartModel {
  final int quantity;
  final int productId;
  final int variantId;

  AddToCartModel({
    required this.quantity,
    required this.productId,
    required this.variantId,
  });

  Map<String, dynamic> toJson() => {
        "quantity": quantity,
        "productId": productId,
        "variantId": variantId,
      };
}
