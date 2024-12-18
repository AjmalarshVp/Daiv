import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_card_gradients.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:go_router/go_router.dart';

class JumbleLevelScreen extends StatefulWidget {
  const JumbleLevelScreen({super.key});

  @override
  State<JumbleLevelScreen> createState() => _JumbleLevelScreenState();
}

class _JumbleLevelScreenState extends State<JumbleLevelScreen> {
  final ValueNotifier<int> selectedFlower = ValueNotifier<int>(0);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(title: 'Jumble words'),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              AssetsPath.bg,
            ),
            fit: BoxFit.fill,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextWidget(
                  textContent: 'Levels',
                  tStyle: style.bold28PrimaryColor!.copyWith(
                    color: Colors.black,
                  ),
                ),
                59.hGap,
                SizedBox(
                  height: 600.h,
                  child: ValueListenableBuilder(
                    valueListenable: selectedFlower,
                    builder: (context, val, _) {
                      return GridView.builder(
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          childAspectRatio: 0.9,
                          crossAxisSpacing: 5,
                          mainAxisSpacing: 5,
                        ),
                        itemBuilder: (BuildContext context, int index) {
                          return GestureDetector(
                            onTap: () {
                              // selectedFlower.value = index;
                              context.push(Routes.jumbleGameScreen);
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color:
                                    // val == index
                                    //     ? const Color(0xffCD9738)
                                    //     :
                                    null,
                              ),
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  gradient:
                                      // val == index
                                      //     ? theme
                                      //         .extension<CustomCardTheme>()!
                                      //         .outLineBorderGradient
                                      //     :
                                      theme
                                          .extension<CustomCardTheme>()!
                                          .outLineDisableBorderGradient,
                                ),
                                child: Container(
                                  height: 112.h,
                                  width: 104.w,
                                  margin: const EdgeInsets.all(1),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: Colors.white,
                                  ),
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      CustomSvgIcons(
                                        height: 40.h,
                                        icon: (index == 0)
                                            ? SvgIcons.unlockIcon
                                            : SvgIcons.lockIcon,
                                      ),
                                      TextWidget(
                                        textContent: 'Level $index',
                                        tStyle: style.regular16!.copyWith(
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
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
    );
  }
}
