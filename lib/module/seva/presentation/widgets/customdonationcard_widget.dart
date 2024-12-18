import 'package:flutter/material.dart';
import '../../data/donationcard_model.dart';
import 'dottedline_widget.dart';

class CustomDonationWidget extends StatelessWidget {
  final DonationCardModel donation;

  const CustomDonationWidget({
    required this.donation,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 16.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 0,
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            donation.name,
            style: const TextStyle(
              fontSize: 16.0,
              fontWeight: FontWeight.bold,
              color: Color(0xFF8D8E9F)
            ),
          ),
          const SizedBox(height: 12.0),

          const DottedLine(),

          const SizedBox(height: 12.0),

          // Title
          Text(
            donation.title,
            style: const TextStyle(
              fontSize: 14.0,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12.0),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '₹ ${donation.amount}',
                style: const TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              GestureDetector(
                onTap: donation.onAddMore,
                child: const Text(
                  'Add More',
                  style: TextStyle(
                    fontSize: 14.0,
                    color: Color(0xFF8C5E26),
                    decoration: TextDecoration.underline,
                    decorationColor: Color(0xFF8C5E26),
                  ),
                ),
              ),
            ],
          ),

          if (donation.title == 'Archana Seva') ...[
            const SizedBox(height: 12.0),

            const DottedLine(),

            const SizedBox(height: 12.0),

            const Text(
              'Yajamana Details:\n'
                  '  1. Name, Gotra, Aries, NA\n'
                  '  2. Name, Gotra, Capricon, NA\n'
                  '  3. Name, Gotra, Leo, NA',
              style: TextStyle(
                fontSize: 14.0,
                color: Color(0xFF67687C),
                decoration: TextDecoration.none,
              ),
            ),

            const SizedBox(height: 8.0),

            GestureDetector(
              onTap: donation.onFillDetails,
              child: const Text(
                'Edit',
                style: TextStyle(
                  fontSize: 14.0,
                  color: Color(0xFF8C5E26),
                  decoration: TextDecoration.underline,
                  decorationColor: Color(0xFF8C5E26),
                ),
              ),
            ),
          ],

        ],
      ),
    );
  }
}
