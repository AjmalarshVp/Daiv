import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/tarot/presentation/widgets/selecting_card.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class TarotCardScreen extends StatefulWidget {
  const TarotCardScreen({super.key});

  @override
  State<TarotCardScreen> createState() => _TarotCardScreenState();
}

class _TarotCardScreenState extends State<TarotCardScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;
    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: appLocalization.divineMessage,
        favIcon: false,
        cartIcon: false,
      ),
      body: Container(
        // decoration: const BoxDecoration(
        //   image: DecorationImage(
        //     image: AssetImage(
        //       AssetsPath.bg,
        //     ),
        //     fit: BoxFit.fill,
        //   ),
        // ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Column(
              children: [
                20.hGap,
                TextWidget(
                  maxLines: 2,
                  textContent: '"${appLocalization.whatWillYouChoose}"',
                  tStyle: style.semiBold24!.copyWith(
                    color: Colors.black,
                  ),
                ),
                20.hGap,
                TextWidget(
                  maxLines: 2,
                  textContent: '"${appLocalization.unlockSacredInsights}"',
                  tStyle: style.regular18!.copyWith(
                    color: Colors.black,
                  ),
                ),
                20.hGap,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SelectingCard(
                      cardDsc: '“${appLocalization.everyCardHasStory}”',
                      cardAssets: AssetsPath.tarotCardSelectorCard,
                      onPressed: () => context.push(Routes.sacredCardsScreen),
                    ),
                    SelectingCard(
                      cardDsc: '“${appLocalization.futureHiddenInNumber}”',
                      cardAssets: AssetsPath.tarotNumSelectorCard,
                      onPressed: () => context.push(Routes.sacredNumbersScreen),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
