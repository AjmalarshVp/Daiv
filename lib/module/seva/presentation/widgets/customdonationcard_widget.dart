import 'package:daiv/module/seva/data/models/seva_cart.dart';
import 'package:daiv/module/seva/data/models/temple_with_sevas_model.dart';
import 'package:daiv/module/seva/presentation/widgets/new_details_widget.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'dottedline_widget.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CustomDonationWidget extends StatelessWidget {
  final DonationCartItem seva;
  final DateTime selectedDate;
  final List<CheckOutAddressModel> addresses;

  const CustomDonationWidget({
    required this.seva,
    required this.selectedDate,
    super.key,
    required this.addresses,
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
                appLocalization.donation,
                style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF8D8E9F)),
              ),
            ],
          ),
          const SizedBox(height: 12.0),
          const DottedLine(),
          const SizedBox(height: 12.0),
          Text(
            seva.name ?? '',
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
                '₹ ${seva.amount}',
                style: const TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              GestureDetector(
                onTap: () {
                  context.pop();
                },
                child: const Text(
                  'Change',
                  style: TextStyle(
                    color: Color(0xFF8C5E26),
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
          12.hGap,
        ],
      ),
    );
  }
}

class CustomSevaWidget extends StatelessWidget {
  final SevaCartItem seva;
  final DateTime selectedDate;
  final List<CheckOutAddressModel> addresses;

  const CustomSevaWidget({
    required this.seva,
    required this.selectedDate,
    super.key,
    required this.addresses,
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
                DateFormat('dd MMMM yyyy, EEEE').format(seva.sevaDate!),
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
            seva.name ?? '',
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
                '₹ ${seva.price}',
                style: const TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.bold,
                ),
              ),

              // GestureDetector(
              //   onTap: () {
              //     context.pop();
              //   },
              //   child: const Text(
              //     'Add more',
              //     style: TextStyle(
              //       color: Color(0xFF8C5E26),
              //       decoration: TextDecoration.underline,
              //     ),
              //   ),
              // ),
            ],
          ),
          12.hGap,
          const DottedLine(),
          const Text(
            "Yajamana Details: ",
            style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Color(0xFF8D8E9F)),
          ),
          ...List.generate(
            seva.sevaParticipant?.length ?? 0,
            (index) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: Row(
                children: [
                  Text(
                    '${index + 1}. ',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Name: ${seva.sevaParticipant?[index].name ?? ""}',
                    style: const TextStyle(fontSize: 15),
                  ),
                ],
              ),
            ),
          ),
          12.hGap,
        ],
      ),
    );
  }
}
