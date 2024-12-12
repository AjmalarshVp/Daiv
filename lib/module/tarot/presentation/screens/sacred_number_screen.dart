import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/tarot/presentation/widgets/number_card.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:go_router/go_router.dart';

class SacredNumbersScreen extends StatefulWidget {
  const SacredNumbersScreen({super.key});

  @override
  State<SacredNumbersScreen> createState() => _SacredNumbersScreenState();
}

class _SacredNumbersScreenState extends State<SacredNumbersScreen> {
  final ValueNotifier<String> selectedCard = ValueNotifier<String>('');
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return CustomScaffold(
      appBar: CustomAppBar(
        title: 'Sacred Cards',
        action: [
          CustomSvgIcons(
            icon: SvgIcons.searchIcon,
          ),
          20.wGap,
          CustomSvgIcons(
            icon: SvgIcons.notificationIcon,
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
                  textContent:
                      '"Unfold the message that destiny holds for you."',
                  tStyle: style.semiBold24!.copyWith(
                    color: Colors.black,
                  ),
                ),
                20.hGap,
                SizedBox(
                  height: 500.h,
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
                          childAspectRatio: 0.6,
                        ),
                        itemCount: 9,
                        itemBuilder: (context, index) {
                          if (val == index.toString()) {
                            return GestureDetector(
                              onTap: () =>
                                  _showDialogBox(context, index.toString()),
                              child: NumberCard(
                                asset: AssetsPath.tarotOpenCard,
                                desc:
                                    '"Love and harmony bring peace to your heart.Chant: '
                                    'Om Shreem Maha Lakshmi Namaha."',
                                index: index,
                              ),
                            );
                          }
                          return GestureDetector(
                            onTap: () {
                              if (selectedCard.value.isEmpty) {
                                selectedCard.value = index.toString();
                                _showDialogBox(context, index.toString());
                              }
                            },
                            child: NumberCard(
                              index: index,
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
        ),
      ),
      bottomSheet: ValueListenableBuilder(
          valueListenable: selectedCard,
          builder: (context, val, _) {
            if (val.isEmpty) {
              return const SizedBox.shrink();
            }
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
                    textContent: 'Come again to try your luck after :',
                    tStyle: style.bold16!.copyWith(
                      color: Colors.black,
                    ),
                  ),
                  const Spacer(),
                  CommonElevatedButton(
                    label: '23h:59m:57s',
                  ),
                  10.hGap,
                ],
              ),
            );
          }),
    );
  }

  _showDialogBox(BuildContext context, String index) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    showDialog(
      context: context,
      builder: (BuildContext context) {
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
                      onTap: () => context.pop(),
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
                20.hGap,
                TextWidget(
                  textContent:
                      '"Love and harmony bring peace to your heart. Offer prayers to Goddess Lakshmi and chant: '
                      'Om Shreem Maha Lakshmiyai Namaha."',
                  tStyle: style.regular14!.copyWith(
                    color: Colors.black,
                  ),
                ),
                20.hGap,
                TextWidget(
                  textContent:
                      '"Facing challenges in your love life?\n\nClick below to visit the Temple section and book a Seva. Offer donations, aarti, or prasadam to invite blessings and bring harmony to your relationship."',
                  tStyle: style.bold14!.copyWith(
                    color: Colors.black,
                  ),
                ),
                60.hGap,
                CommonElevatedButton(
                  height: 56.h,
                  width: 156.w,
                  label: 'Book Seva',
                  bgColor: Colors.white,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
