import 'dart:math';

import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/module/store/products/data/model/products_model.dart';
import 'package:daiv/module/store/products/domain/repositories/product_api.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'products_event.dart';

part 'products_state.dart';

class ProductsBloc extends Bloc<ProductsEvent, ProductsState> {
  final ProductApi productApi;

  ProductsBloc({required this.productApi}) : super(InitialState()) {
    on<GetProductsByCategory>(_getProductsByCategory);
    on<GetProductsBySubCategory>(_getProductsBySubCategory);
  }

  void _getProductsByCategory(
      GetProductsByCategory event, Emitter<ProductsState> emit) async {
    try {
      ProductListModel response = await productApi.getProductsByCategory(
          event.categoryId, event.isProduct);
      emit(Products(data: response));
    } on NetworkResponseModel catch (e) {
      emit(ProductError(errorMessage: e.message));
    }
  }

  void _getProductsBySubCategory(
      GetProductsBySubCategory event, Emitter<ProductsState> emit) async {
    try {


      ProductListModel response = await productApi.getProductsBySubCategory(
          event.subCategoryId, event.categoryId);
      emit(Products(data: response));
    } on NetworkResponseModel catch (e) {
      emit(ProductError(errorMessage: e.message));
    }
  }
}
