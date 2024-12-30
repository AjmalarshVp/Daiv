import 'package:flutter/material.dart';

class ProductDetailsScreenArgs {
  ProductDetailsScreenArgs({required this.productId, required this.context});

  final BuildContext? context;
  final int productId;
}
