import 'package:daiv/common_import.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';


class DonationItemCard extends StatelessWidget {
  final String itemName;
  final String amount;
  final String title;
  final VoidCallback onAddMorePressed;

  const DonationItemCard({
    required this.itemName,
    required this.amount,
    required this.title,
    required this.onAddMorePressed,
  });

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    return Container(
      margin: EdgeInsets.symmetric(vertical: 8.0),
      padding: EdgeInsets.all(16.0),
      width: MediaQuery.of(context).size.width * 0.8,
      height: 145.0,
      decoration: BoxDecoration(
        color: Colors.white,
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


          Divider(
            color: Colors.grey[300],
            thickness: 1.5,
          ),



          Text(
            itemName,
            style: TextStyle(
              fontSize: 14.0,
              fontWeight: FontWeight.bold,
            ),
          ),


          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Donation amount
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
                    decorationColor: Color(0xFF8C5E26),
                  ),
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
