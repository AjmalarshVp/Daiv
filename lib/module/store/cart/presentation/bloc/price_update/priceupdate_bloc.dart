import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'priceupdate_event.dart';

part 'priceupdate_state.dart';

class PriceupdateBloc extends Bloc<PriceupdateEvent, PriceupdateState> {
  PriceupdateBloc() : super(PriceupdateInitial()) {
    on<UpdateProductPrice>(_updatePrice);
  }

  void _updatePrice(UpdateProductPrice event, emit) async {
    emit(UpdateProductPriceState(
      totalPrice: event.totalPrice,
      tax: event.totalTax,
    ));
  }
}
