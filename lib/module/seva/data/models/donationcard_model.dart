import 'dart:ui';

class DonationCardModel {
  final String name;
  final String title;
  final String amount;
  final VoidCallback onAddMore;
  final VoidCallback? onFillDetails;

  DonationCardModel({
    required this.name,
    required this.title,
    required this.amount,
    required this.onAddMore,
    this.onFillDetails,
  });
}
