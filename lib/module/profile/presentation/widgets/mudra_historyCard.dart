import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';
import '../../../../utils/constants/assets_path.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';


class PrizeHistoryContainer extends StatelessWidget {
  final String prizeName;
  final String creditDebit; // Can be 'Credit' or 'Debit'
  final double amount;

  const PrizeHistoryContainer({
    super.key,
    required this.prizeName,
    required this.creditDebit,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;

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
      padding: const EdgeInsets.all(8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextWidget(
                  textContent: prizeName,
                  tAlign: TextAlign.start,
                  tStyle: style.bold16!.copyWith(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextWidget(
                  textContent:
                  '${appLocalization.youEarnedMudras} $amount ${appLocalization.mudrasOn } $prizeName',
                  maxLines: 2,
                  tAlign: TextAlign.start,
                  tStyle: style.medium14!.copyWith(
                    color: Colors.black,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          20.wGap,
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: Image.asset(
                  AssetsPath.mudraCoin, // Reference AssetsPath constant
                  // height: 30,
                  // width: 300,
                  fit: BoxFit.cover,
                ),
              ),
              10.hGap,
              // const Spacer(),
              TextWidget(
                textContent: '${amount.toInt()}',
                tStyle: style.bold16!.copyWith(
                  color: creditDebit == appLocalization.credit
                      ? Color(0xff9BB34E)
                      : Color(0xffDC3E3E),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
