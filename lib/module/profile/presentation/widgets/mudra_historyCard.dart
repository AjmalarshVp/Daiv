import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/constants/assets_path.dart';

class PrizeHistoryContainer extends StatelessWidget {
  final String prizeName;
  final String priceDetails;
  final String creditDebit;  // Can be 'Credit' or 'Debit'
  final double amount;

  PrizeHistoryContainer({
    required this.prizeName,
    required this.priceDetails,
    required this.creditDebit,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);  // Access theme for styling

    return Container(
      margin: const EdgeInsets.only(right: 10, left: 10, top: 10),
      height: 100,
      width: 300,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF000000).withOpacity(0.14),
            blurRadius: 3,
            spreadRadius: 1,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.stretch,

          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  prizeName,
                  style: theme.extension<TextStyleThemeExtension>()?.bold18?.copyWith(color: Colors.black),

                ),

                Text(
                  priceDetails,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.extension<TextStyleThemeExtension>()?.medium16?.copyWith(color: Colors.black),

                ),
                // const Spacer()

              ],
            ),
            20.wGap,
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

Center(child:

        Image.asset(
                    AssetsPath.mudraCoin, // Reference AssetsPath constant
                    // height: 30,
                    // width: 300,
                    fit: BoxFit.cover,
                  )
    ,)
,
                10.hGap,


                // const Spacer(),
                Text(
                  '${creditDebit == 'Credit' ? '+' : '-'}${amount.toStringAsFixed(0)}',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontSize: 12,
                    color: creditDebit == 'Credit'
                        ? Color(0xff9BB34E) // Color for Credit (greenish)
                        : Color(0xffDC3E3E), // Color for Debit (redish)
                  ),
                ),


              ],
            ),
          ],
        ),
      ),
    );
  }
}
