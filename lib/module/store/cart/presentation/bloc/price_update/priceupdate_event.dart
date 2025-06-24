part of 'priceupdate_bloc.dart';

@immutable
sealed class PriceupdateEvent {}

class UpdateProductPrice extends PriceupdateEvent {
  final int totalPrice;
  final int totalTax;

  UpdateProductPrice({required this.totalPrice, required this.totalTax});
}
