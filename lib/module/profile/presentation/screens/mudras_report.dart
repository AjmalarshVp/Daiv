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
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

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
  });

  @override
  State<MudrasReport> createState() => MudrasReporteState();
}

class MudrasReporteState extends State<MudrasReport> {
  MudrasHistoryModel? historyData;
  int totalCoins = 0;

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Daiv Mudras',
        favIcon: false,
        notificationIcon: false,
        cartIcon: false,
        searchIcon: false,
      ),
      body: Container(
        // decoration: const BoxDecoration(
        //   image: DecorationImage(
        //     image: AssetImage(AssetsPath.bg),
        //     fit: BoxFit.fill,
        //   ),
        // ),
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
                      if (historyData != null) {
                        for (var i in historyData!.content) {
                          totalCoins += i.points?.toInt() ?? 0;
                        }
                      }
                    }
                  },
                  builder: (context, state) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          AssetsPath.daivMudraHistory,
                          // Reference AssetsPath constant
                          height: 250,
                          width: 300,
                          fit: BoxFit.contain,
                        ),
                        20.hGap,
                        // CoinsCard(
                        //   mudras: totalCoins,
                        //   onPressed: () {},
                        // ),
                        20.hGap,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            10.wGap,
                            SizedBox(
                              width: 25,
                              child: Image.asset(
                                AssetsPath.daivCoinImage,
                                fit: BoxFit.contain,
                              ),
                            ),
                            20.wGap,
                            TextWidget(
                              textContent:'My Daiv Mudras:${totalCoins}',
                              tStyle: style.bold16!.copyWith(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        20.hGap,
                        Row(
                          children: [
                            10.wGap,
                            SizedBox(
                              width: 25,
                              child: Image.asset(
                                AssetsPath.diyaImage,
                                fit: BoxFit.contain,
                              ),
                            ),
                            20.wGap,
                            TextWidget(
                              textContent: 'Daiv Mudra History',
                              tStyle: style.bold16!.copyWith(
                                color: Colors.black,
                                fontWeight: FontWeight.w700,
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
                                creditDebit:  appLocalization.credit ,
                                amount: prize.points?.toDouble() ?? 0,
                              );
                            },
                          )
                        else if (historyData != null &&
                            historyData!.content.isEmpty)
                          Align(
                            alignment: Alignment.topCenter,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                appLocalization.noHistoryAvailable ,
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
