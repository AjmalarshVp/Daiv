import 'package:daiv/module/store/products/presentation/bloc/products/products_bloc.dart';
import 'package:flutter/material.dart';

class ProductDetailsScreenArgs {
  ProductDetailsScreenArgs({
    required this.productId,
    required this.context,
    required this.productType,
    // this.categoryId,
    // this.productsBloc,
  });

  final BuildContext? context;
  final int productId;
  final String productType;
  // final int? categoryId;
  // final ProductsBloc? productsBloc;
}
