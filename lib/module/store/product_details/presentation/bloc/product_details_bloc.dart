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
  late ProductDetailsModel response;

  ProductDetailsBloc({required this.productDetailsApi})
      : super(InitialState()) {
    on<GetProductDetails>(_getProductDetails);
  }

  void _getProductDetails(
      GetProductDetails event, Emitter<ProductDetailsState> emit) async {
    try {
      response = await productDetailsApi.getProductDetails(
          event.productId, event.productType);

      List<String> images = [];
      // response.imagesUrl;
      num discount = response.mrp! - response.sellingPrice!;
      bool showOff = discount != 0.0;
      String off =
          (((response.mrp! - response.sellingPrice!) * 100) / response.mrp!)
              .ceil()
              .toString();

      print(".........response..........fav........${response.favourite}");
      print(".........response..........fav........${response.favourite}");
      print(".........response..........fav........${response.favourite}");
      print(".........response..........fav........${response.favourite}");
      print(".........response..........fav........${response.favourite}");
      emit(DetailsLoading());
      emit(ProductDetails(
          details: response,
          showOff: showOff,
          off: off,
          images: images,
          isFav: response.favourite ?? false));
    } on NetworkResponseModel catch (e) {
      emit(ProductDetailsError(errorMessage: e.message));
    }
  }
}
