part of 'priceupdate_bloc.dart';

@immutable
sealed class PriceupdateState {}

final class PriceupdateInitial extends PriceupdateState {}

class UpdateProductPriceState extends PriceupdateState {
  final int totalPrice;
  final int tax;

  UpdateProductPriceState({required this.totalPrice, required this.tax});
}
