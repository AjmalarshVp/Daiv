import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

class BillingCardWidget extends StatelessWidget {
  final double pujariPrice;
  final int pujaItems;
  final double tax;
  final double couponDiscount;
  final double mudraSavings;
  final double platformFee;
  final double totalAmount;

  const BillingCardWidget({
    super.key,
    required this.pujariPrice,
    required this.pujaItems,
    required this.tax,
    required this.couponDiscount,
    required this.mudraSavings,
    required this.platformFee,
    required this.totalAmount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        children: [
          _buildBillingRow('Pujari Price', '₹$pujariPrice', isRegular: true),
          10.hGap,
          _buildBillingRow('Puja Items', '₹$pujaItems', isRegular: true),
          10.hGap,
          _buildBillingRow('Tax', '₹$tax', isRegular: true),
          10.hGap,
          _buildBillingRow(
            'Coupon Discount',
            '-₹$couponDiscount',
            textColor: const Color(0xFF47B881),
            isRegular: true,
          ),
          10.hGap,
          _buildBillingRow(
            'Savings using Mudra',
            '-₹$mudraSavings',
            textColor: const Color(0xFF47B881),
            isRegular: true,
          ),
          10.hGap,
          _buildBillingRow('Platform Fee', '₹$platformFee', isRegular: true),
          16.hGap,
          _buildBillingRow('Total Amount', '₹$totalAmount', isBold: true),
        ],
      ),
    );
  }

  // Helper method to build each billing row
  Widget _buildBillingRow(
    String label,
    String amount, {
    Color? textColor,
    bool isBold = false,
    bool isRegular = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isRegular ? 14 : 16,
            fontWeight: isBold ? FontWeight.w600 : FontWeight.w400,
            fontFamily: "Manrope",
            color: textColor ?? Colors.black,
          ),
        ),
        Text(
          amount,
          style: TextStyle(
            fontSize: isRegular ? 14 : 17,
            fontWeight: isBold ? FontWeight.w700 : FontWeight.w600,
            fontFamily: "CabinetGrotesk",
            color: textColor ?? Colors.black,
          ),
        ),
      ],
    );
  }
}
