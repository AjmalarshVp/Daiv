import 'package:flutter/material.dart';

import '../../data/models/donationcard_model.dart';

class PaymentDetailsWidget extends StatelessWidget {
  final List<DonationCardModel> donations;
  final String redeemMudrasSelected;
  final String pettyAmount;
  final Function(int) onTotalAmountCalculated;

  const PaymentDetailsWidget({
    super.key,
    required this.donations,
    required this.redeemMudrasSelected,
    required this.pettyAmount,
    required this.onTotalAmountCalculated,
  });

  @override
  Widget build(BuildContext context) {
    const subtotal = 100;
    const shippingCharges = 50;
    const redeemmudras = 398;
    final totalAmount = subtotal +
        shippingCharges +
        donations.fold<int>(
          0,
          (sum, donation) => sum + int.parse(donation.amount),
        ) -
        redeemmudras;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      onTotalAmountCalculated(totalAmount);
    });

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Payment Details',
          style: const TextStyle(
            fontSize: 20.0,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16.0),
        for (var donation in donations)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  donation.name,
                  style: const TextStyle(
                      fontSize: 14.0,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF67687C)),
                ),
                Text(
                  '₹ ${donation.amount}',
                  style:
                      const TextStyle(fontSize: 14.0, color: Color(0xFF67687C)),
                ),
              ],
            ),
          ),
        if (pettyAmount.isNotEmpty)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Hundi',
                style: TextStyle(
                    fontSize: 14.0,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF67687C)),
              ),
              Text(
                '₹ $pettyAmount',
                style:
                    const TextStyle(fontSize: 14.0, color: Color(0xFF67687C)),
              ),
            ],
          ),
        if (redeemMudrasSelected.isNotEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Redeem Mudras',
                  style: const TextStyle(
                    fontSize: 14.0,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF67687C),
                  ),
                ),
                Text(
                  '-₹ $redeemmudras',
                  style:
                      const TextStyle(fontSize: 14.0, color: Color(0xFF67687C)),
                ),
              ],
            ),
          ),
        const SizedBox(height: 8.0),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Subtotal (inclusive of tax)',
              style: TextStyle(
                  fontSize: 14.0,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF67687C)),
            ),
            Text(
              '₹ $subtotal',
              style: const TextStyle(fontSize: 14.0, color: Color(0xFF67687C)),
            ),
          ],
        ),
        const SizedBox(height: 8.0),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Shipping Charges',
              style: TextStyle(
                  fontSize: 14.0,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF67687C)),
            ),
            Text(
              '₹ $shippingCharges',
              style: const TextStyle(fontSize: 14.0, color: Color(0xFF67687C)),
            ),
          ],
        ),
        const SizedBox(height: 16.0),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Total Amount',
              style: TextStyle(
                fontSize: 16.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '₹ $totalAmount',
              style: const TextStyle(
                fontSize: 16.0,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
