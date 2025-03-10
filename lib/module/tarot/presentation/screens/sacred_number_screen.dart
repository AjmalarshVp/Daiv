import 'dart:async';

import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/tarot/domain/tarot_repository_impl.dart';
import 'package:daiv/module/tarot/presentation/bloc/tarot_bloc.dart';
import 'package:daiv/module/tarot/presentation/widgets/number_card.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class SacredNumbersScreen extends StatefulWidget {
  const SacredNumbersScreen({super.key});

  @override
  State<SacredNumbersScreen> createState() => _SacredNumbersScreenState();
}

class _SacredNumbersScreenState extends State<SacredNumbersScreen> {
  final ValueNotifier<String> selectedCard = ValueNotifier<String>('');

  String date = '';
  String tarotContent = '';
  bool isLoading = false;
  bool isTarotPlayed = false;
  late TarotBloc bloc;
  DateTime now = DateTime.now();

  final ValueNotifier<String> leftTime = ValueNotifier<String>('00:00:00');

  Timer? timer;

  void startCountdown() {
    String decrementTime(String time) {
      List<String> parts = time.split(':');
      int hours = int.parse(parts[0].replaceAll('h', ''));
      int minutes = int.parse(parts[1].replaceAll('m', ''));
      int seconds = int.parse(parts[2].replaceAll('s', ''));

      if (seconds > 0) {
        seconds--;
      } else {
        if (minutes > 0) {
          minutes--;
          seconds = 59;
        } else {
          if (hours > 0) {
            hours--;
            minutes = 59;
            seconds = 59;
          } else {
            timer?.cancel();
            return "00h:00m:00s";
          }
        }
      }
      return '${hours.toString().padLeft(2, '0')}h:${minutes.toString().padLeft(2, '0')}m:${seconds.toString().padLeft(2, '0')}s';
    }

    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      leftTime.value = decrementTime(leftTime.value);
    });
  }

  @override
  void initState() {
    super.initState();
    date = DateFormat('yyyy-MM-dd').format(DateTime.now());

    bloc = TarotBloc(TarotRepositoryImpl())
      ..add(
        GetTarotEvent(
          date: date,
          isText: false,
        ),
      );
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;
    return BlocProvider(
      create: (context) => bloc,
      child: BlocConsumer<TarotBloc, TarotState>(
        listener: (context, state) {
          if (state is TarotLoadingState) {
            isLoading = true;
            tarotContent = '';
          }
          if (state is TarotFetchState) {
            isLoading = false;
            tarotContent = state.tarot.tarotContents ?? '';
            isTarotPlayed = !state.tarot.firstTimePlayed;
            leftTime.value = state.tarot.timeLeft.replaceAllMapped(
              RegExp(r'(\d{2}):(\d{2}):(\d{2})'),
              (match) => "${match[1]}h:${match[2]}m:${match[3]}s",
            );
            startCountdown();
            selectedCard.value = state.tarot.cardIndex == null
                ? ''
                : state.tarot.cardIndex.toString() ?? '';
          }
          if (state is TarotErrorState) {
            isLoading = false;
            tarotContent = '';
            isTarotPlayed = true;
          }
          if (state is CloseButtonClickState) {
            isTarotPlayed = true;
          }
        },
        builder: (context, state) {
          return CustomScaffold(
            appBar: CustomAppBar(
              title: appLocalization.sacredNumbers,
              action: [
                CustomSvgIcons(
                  icon: SvgIcons.searchIcon,
                  onTap: () {
                    context.push(Routes.globalSearchScreen);
                  },
                ),
                20.wGap,
                CustomSvgIcons(
                  icon: SvgIcons.notificationIcon,
                  onTap: () {
                    context.push(Routes.notificationAllPage);
                  },
                ),
                15.wGap,
              ],
            ),
            body: SafeArea(
              child: Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(
                      AssetsPath.tarotBg,
                    ),
                    fit: BoxFit.fill,
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: Column(
                    children: [
                      20.hGap,
                      TextWidget(
                        maxLines: 2,
                        textContent: '"${appLocalization.pickNumberMeaning}"',
                        tStyle: style.semiBold20BlackPrimary!.copyWith(
                          color: Colors.black,
                        ),
                      ),
                      if (isLoading)
                        const Center(child: CircularProgressIndicator())
                      else
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // 20.hGap,
                              Expanded(
                                child: ValueListenableBuilder(
                                  valueListenable: selectedCard,
                                  builder: (context, val, _) {
                                    return GridView.builder(
                                      shrinkWrap: true,
                                      gridDelegate:
                                          const SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 3,
                                        mainAxisSpacing: 10,
                                        crossAxisSpacing: 1,
                                        childAspectRatio: 0.65,
                                      ),
                                      itemCount: 9,
                                      itemBuilder: (context, index) {
                                        int displayIndex = index + 1;

                                        if (val == displayIndex.toString()) {
                                          return GestureDetector(
                                            onTap: () => _showDialogBox(
                                                context, displayIndex.toString()),
                                            child: NumberCard(
                                              asset: AssetsPath.tarotOpenCard,
                                              desc: tarotContent,
                                              index: displayIndex,
                                            ),
                                          );
                                        }
                                        return GestureDetector(
                                          onTap: () {
                                            if (val.isEmpty && !isTarotPlayed) {
                                              selectedCard.value =
                                                  displayIndex.toString();
                                              _showDialogBox(
                                                  context, displayIndex.toString());
                                            }
                                          },
                                          child: NumberCard(
                                            index: displayIndex,
                                          ),
                                        );
                                      },
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
            bottomSheet: ValueListenableBuilder(
                valueListenable: selectedCard,
                builder: (context, val, _) {
                  if (isTarotPlayed) {
                    return Container(
                      height: 119.h,
                      width: MediaQuery.sizeOf(context).width,
                      padding: EdgeInsets.symmetric(horizontal: 15.w),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                      ),
                      child: Column(
                        children: [
                          10.hGap,
                          TextWidget(
                            textContent:
                                appLocalization.comeAgainToTryLuckAfter,
                            tStyle: style.bold16!.copyWith(
                              color: Colors.black,
                            ),
                          ),
                          const Spacer(),
                          ValueListenableBuilder<String>(
                              valueListenable: leftTime,
                              builder: (context, time, _) {
                                return CommonElevatedButton(
                                  label: time,
                                );
                              }),
                          10.hGap,
                        ],
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                }),
          );
        },
      ),
    );
  }

  _showDialogBox(BuildContext context, String index) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    showDialog(
      context: context,
      builder: (BuildContext context) {
        bloc.add(PostCardEvent(
            cardIndex: int.parse(index),
            date: DateFormat('yyyy-MM-dd').format(now),
            isText: false));
        return Dialog(
          insetPadding: const EdgeInsets.all(0),
          backgroundColor: Colors.transparent,
          // shape: RoundedRectangleBorder(
          //   borderRadius: BorderRadius.circular(20.0),
          // ),
          child: Container(
            width: MediaQuery.sizeOf(context).width,
            height: 557.h,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  AssetsPath.tarotDialogCard,
                ),
                fit: BoxFit.fill,
              ),
            ),
            padding: EdgeInsets.symmetric(horizontal: 45.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    const Spacer(),
                    CustomSvgIcons(
                      icon: SvgIcons.closeCircleIcon,
                      color: Colors.white,
                      onTap: () {
                        bloc.add(CloseButtonClick());
                        context.pop();
                      },
                    ),
                    10.wGap,
                  ],
                ),
                TextWidget(
                  textContent: index,
                  tStyle: style.medium30!.copyWith(
                    color: Colors.black,
                    fontSize: 64,
                  ),
                ),
                10.hGap,
                Center(
                  child: SizedBox(
                    width: 263,
                    height: 320,
                    child: SingleChildScrollView(
                      child: TextWidget(
                        textContent: tarotContent,
                        // '"Love and harmony bring peace to your heart. Offer prayers to Goddess Lakshmi and chant: '
                        // 'Om Shreem Maha Lakshmiyai Namaha."',
                        tStyle: style.bold22!.copyWith(
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ),
                // 20.hGap,
                // TextWidget(
                //   textContent:
                //       '"Facing challenges in your love life?\n\nClick below to visit the Temple section and book a Seva. Offer donations, aarti, or prasadam to invite blessings and bring harmony to your relationship."',
                //   tStyle: style.bold14!.copyWith(
                //     color: Colors.black,
                //   ),
                // ),
                // 40.hGap,
                // CommonElevatedButton(
                //   height: 56.h,
                //   width: 156.w,
                //   label: 'Book Seva',
                //   textColor: Colors.black,
                //   bgColor: Colors.white,
                // ),
              ],
            ),
          ),
        );
      },
    );
  }
}
