import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/module/store/product_details/data/model/product_details_model.dart';
import 'package:daiv/module/store/product_details/domain/repositories/product_details_api.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'product_details_event.dart';
part 'product_details_state.dart';

class ProductDetailsBloc
    extends Bloc<ProductDetailsEvent, ProductDetailsState> {
  final ProductDetailsApi productDetailsApi;
  late final ProductDetailsModel response;

  ProductDetailsBloc({required this.productDetailsApi})
      : super(InitialState()) {
    on<GetProductDetails>(_getProductDetails);
  }

  void _getProductDetails(
      GetProductDetails event, Emitter<ProductDetailsState> emit) async {
    try {
      response = await productDetailsApi.getProductDetails(event.productId);

      int selectedVariantId = -1;
      num price;
      num discountedPrice;
      num discount;
      bool showOff;
      String off;
      List<String> images;

      images = response.imagesUrl;
      price = response.sellingPrice;
      discount = response.mrp - response.sellingPrice;
      discountedPrice = price - discount;
      showOff = discount != 0.0;
      off = ((discount * 100) / price).toStringAsFixed(2);

      emit(ProductDetails(
          details: response,
          selectedVariantId: selectedVariantId,
          price: price,
          discount: discount,
          discountedPrice: discountedPrice,
          showOff: showOff,
          off: off,
          images: images));
    } on NetworkResponseModel catch (e) {
      emit(ProductDetailsError(errorMessage: e.message));
    }
  }
}
