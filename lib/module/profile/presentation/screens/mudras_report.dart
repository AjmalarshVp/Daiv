import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/profile/data/domain/profile_repository_impl.dart';
import 'package:daiv/module/profile/data/model/mudras_history_model.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_bloc.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_event.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_state.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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

class MudrasReport extends StatefulWidget {
  const MudrasReport({
    super.key,
    required this.totalCoins,
  });

  final int totalCoins;

  @override
  State<MudrasReport> createState() => MudrasReporteState();
}

class MudrasReporteState extends State<MudrasReport> {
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

  MudrasHistoryModel? historyData;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Mudras',
        favIcon: false,
        notificationIcon: false,
        cartIcon: false,
        searchIcon: false,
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
              child: BlocProvider(
                create: (context) =>
                    ProfileBloc(profileRepository: ProfileRepository())
                      ..add(
                        GetAllMudrasHistoryEvent(),
                      ),
                child: BlocConsumer<ProfileBloc, ProfileState>(
                  listener: (context, state) {
                    if (state is MudrasHistoryFetchedState) {
                      historyData = state.history;
                    }
                  },
                  builder: (context, state) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          AssetsPath.mudraTopCoin,
                          // Reference AssetsPath constant
                          height: 250,
                          width: 300,
                          fit: BoxFit.contain,
                        ),
                        20.hGap,
                        CoinsCard(
                          mudras: widget.totalCoins,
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
                        if (historyData != null &&
                            historyData!.content.isNotEmpty)
                          ListView.builder(
                            shrinkWrap: true,
                            itemCount: historyData!.content.length,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              final prize = historyData!.content[index];
                              return PrizeHistoryContainer(
                                prizeName: prize.pointAwardedFor ?? '',
                                creditDebit: 'Credit',
                                amount: prize.points?.toDouble() ?? 0,
                              );
                            },
                          )
                        else if (historyData != null &&
                            historyData!.content.isEmpty)
                          const Align(
                            alignment: Alignment.topCenter,
                            child: Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                'No history available',
                              ),
                            ),
                          )
                        else
                          const Center(child: CircularProgressIndicator()),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
