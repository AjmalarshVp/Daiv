import 'package:daiv/module/seva/data/temple_with_sevas_model.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dottedline_widget.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';


class CustomDonationWidget extends StatelessWidget {
  final Seva seva;
  final DateTime selectedDate;

  const CustomDonationWidget({
    required this.seva,
    required this.selectedDate,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 16.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 6,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
               Text(
               appLocalization.seva,
                style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF8D8E9F)),
              ),
              Text(
                DateFormat('dd MMMM yyyy, EEEE').format(selectedDate),
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF8D8E9F),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12.0),
          const DottedLine(),
          const SizedBox(height: 12.0),
          Text(
            seva.itemName ?? '',
            style: const TextStyle(
              fontSize: 14.0,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12.0),
          Text(
            '₹ ${seva.price}',
            style: const TextStyle(
              fontSize: 16.0,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
