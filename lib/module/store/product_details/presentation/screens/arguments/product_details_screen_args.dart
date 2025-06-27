import 'package:flutter/material.dart';

class ProductDetailsScreenArgs {
  ProductDetailsScreenArgs(
      {required this.productId,
      required this.context,
      required this.productType});

  final BuildContext? context;
  final int productId;
  final String productType;
}
