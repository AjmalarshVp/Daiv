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
    on<AddToFav>(_addedToFav);
  }

  void _getProductsByCategory(
      GetProductsByCategory event, Emitter<ProductsState> emit) async {
    try {
      ProductListModel response = await productApi.getProductsByCategory(
          event.categoryId,
          event.isProduct,
          event.sortBy ?? "",
          event.queryParameters);
      emit(Products(data: response));
    } on NetworkResponseModel catch (e) {
      emit(ProductError(errorMessage: e.message));
    }
  }

  void _getProductsBySubCategory(
      GetProductsBySubCategory event, Emitter<ProductsState> emit) async {
    try {
      ProductListModel response = await productApi.getProductsBySubCategory(
          event.subCategoryId,
          event.categoryId,
          event.sortBy ?? "",
          event.queryParameters);
      emit(Products(data: response));
    } on NetworkResponseModel catch (e) {
      emit(ProductError(errorMessage: e.message));
    }
  }

  void _addedToFav(AddToFav event, Emitter<ProductsState> emit) async {
    try {
      bool response =
          await productApi.addedToFav(event.productId, event.productType);
      emit(AddedToFavState());
    } on NetworkResponseModel catch (e) {
      emit(ProductError(errorMessage: e.message));
    }
  }
}
