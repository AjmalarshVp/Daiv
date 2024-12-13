import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../config/ui_themes/theme.dart';

import '../widgets/mudra_card.dart';
import '../widgets/mudra_historyCard.dart';

// Define PrizeHistory model
class PrizeHistory {
  final String prizeName;
  final String priceDetails;
  final String creditDebit;
  final double amount;

  PrizeHistory({
    required this.prizeName,
    required this.priceDetails,
    required this.creditDebit,
    required this.amount,
  });
}

class Mudras_Report extends StatefulWidget {
  const Mudras_Report({super.key});

  @override
  State<Mudras_Report> createState() => Mudras_ReporteState();
}

class Mudras_ReporteState extends State<Mudras_Report> {
  @override
  Widget build(BuildContext context) {
    int myMudras = 0; // Example variable to display mudras count

    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    // Dummy prize history list
    final List<PrizeHistory> prizeHistoryList = [
      PrizeHistory(
        prizeName: "Bagyachakra",
        priceDetails: "You earned 50 Mudras on Bagyachakra",
        creditDebit: "Credit",
        amount: 50,
      ),
      PrizeHistory(
        prizeName: "Seva",
        priceDetails: "You earned 50 Mudras on Bagyachakra",
        creditDebit: "Credit",
        amount: 50,
      ),
      PrizeHistory(
        prizeName: "Bagyachakra",
        priceDetails: "You earned 50 Mudras on Bagyachakra",
        creditDebit: "Credit",
        amount: 50,
      ),
      PrizeHistory(
        prizeName: "Seva",
        priceDetails: "You redeem 50 Mudras on Bagyachakra",
        creditDebit: "Debit",
        amount: 50,
      ),
      PrizeHistory(
        prizeName: "Bagyachakra",
        priceDetails: "You earned 50 Mudras on Bagyachakra",
        creditDebit: "Credit",
        amount: 30.25,
      ),
    ];

    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Mudras',
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AssetsPath.bg),
            fit: BoxFit.fill,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    AssetsPath.mudraTopCoin, // Reference AssetsPath constant
                    height: 250,
                    width: 300,
                    fit: BoxFit.contain,
                  ),
                  20.hGap,
                  CoinsCard(
                    mudras: myMudras,
                    onPressed: () {},
                  ),
                  20.hGap,
                  Row(
                    children: [
                      10.wGap,
                      SizedBox(
                        width: 25,
                        child: Image.asset(
                          "assets/png/Group 3.png",
                          fit: BoxFit.contain,
                        ),
                      ),
                      20.wGap,
                      TextWidget(
                        textContent: 'Mudra History',
                        tStyle: style.bold16!.copyWith(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  10.hGap,
                  ListView.builder(
                    shrinkWrap: true,
                    itemCount: prizeHistoryList.length,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final prize = prizeHistoryList[index];
                      return PrizeHistoryContainer(
                        prizeName: prize.prizeName,
                        priceDetails: prize.priceDetails,
                        creditDebit: prize.creditDebit,
                        amount: prize.amount,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
