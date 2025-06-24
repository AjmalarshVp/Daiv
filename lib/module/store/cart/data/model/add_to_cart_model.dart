class AddToCartModel {
  final int quantity;
  final int productId;
  final String productType;

  AddToCartModel(
      {required this.quantity,
      required this.productId,
      required this.productType});

  Map<String, dynamic> toJson() => {
        "quantity": quantity,
        "productId": productId,
        "productType": productType
      };
}
