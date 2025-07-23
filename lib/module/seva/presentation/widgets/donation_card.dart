import '../../../../common_import.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class DonationItemCard extends StatelessWidget {
  final String itemName;
  final String amount;
  final String title;
  final VoidCallback onAddMorePressed;
  final bool isDisabled;
  final bool isSelected;

  const DonationItemCard({
    super.key,
    required this.itemName,
    required this.amount,
    required this.title,
    required this.onAddMorePressed,
    this.isDisabled = false,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    return Opacity(
      opacity: isDisabled ? 0.4 : 1.0,
      child: IgnorePointer(
        ignoring: isDisabled,
        child: Container(
          margin: EdgeInsets.symmetric(vertical: 8.0),
          padding: EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: isSelected ? Colors.amber[100] : Colors.white,
            borderRadius: BorderRadius.circular(12.0),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.3),
                spreadRadius: 2,
                blurRadius: 4,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 14.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[500],
                ),
              ),
              SizedBox(height: 8.0),
              Divider(thickness: 1.5, color: Colors.grey[300]),
              Text(
                itemName,
                style: const TextStyle(
                  fontSize: 14.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    amount,
                    style: const TextStyle(
                      fontSize: 14.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton(
                    onPressed: onAddMorePressed,
                    child: Text(
                      appLocalization.addMore,
                      style: const TextStyle(
                        color: Color(0xFF8C5E26),
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
