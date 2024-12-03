import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/game/presentation/widgets/card_button.dart';
import 'package:daiv/module/game/presentation/widgets/card_gradient_border.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:go_router/go_router.dart';

class GameLandingPage extends StatefulWidget {
  const GameLandingPage({super.key});

  @override
  State<GameLandingPage> createState() => _GameLandingPageState();
}

class _GameLandingPageState extends State<GameLandingPage> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Anand Kshetra',
        action: [
          Container(
            height: 36.h,
            width: 140.w,
            margin: EdgeInsets.symmetric(horizontal: 15.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(5),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextWidget(
                  textContent: 'Mudras : ${122}',
                  tStyle: style.bold14!.copyWith(
                    color: Colors.black,
                  ),
                ),
                Image.asset(
                  AssetsPath.mudrasIcon,
                ),
              ],
            ),
          ),
        ],
      ),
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
              children: [
                24.hGap,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    CardButton(
                      onPressed: () {},
                      buttonName: 'Memory Match',
                      buttonIcon: AssetsPath.memoryGameIcon,
                    ),
                    CardButton(
                      onPressed: () {},
                      buttonName: 'Jumble Words',
                      buttonIcon: AssetsPath.jumbleGameIcon,
                    ),
                    CardButton(
                      onPressed: () {},
                      buttonName: 'Path to devotion',
                      buttonIcon: AssetsPath.devotionGameIcon,
                    ),
                    CardButton(
                      onPressed: () {},
                      buttonName: 'Find the items',
                      buttonIcon: AssetsPath.findGameIcon,
                    ),
                  ],
                ),
                24.hGap,
                CardGradientBorder(
                  onPressed: () {
                    context.push(Routes.quizLandingPage);
                  },
                  height: 70.h,
                  widgets: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Image.asset(
                        AssetsPath.quizGameIcon,
                      ),
                      15.wGap,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          TextWidget(
                            textContent: 'Quiz',
                            tStyle: style.medium12!.copyWith(
                              color: Colors.black,
                            ),
                          ),
                          TextWidget(
                            textContent: 'Test Your Spiritual Knowledge',
                            tStyle: style.medium12!.copyWith(
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                24.hGap,
                CardGradientBorder(
                  padding:
                      EdgeInsets.symmetric(vertical: 15.h, horizontal: 15.w),
                  onPressed: () {},
                  height: 380.h,
                  widgets: Stack(
                    alignment: Alignment.center,
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextWidget(
                            textContent: 'TRY YOUR LUCK!',
                            tStyle: style.bold18!.copyWith(
                              color: Colors.black,
                            ),
                          ),
                          Container(
                            height: 177.h,
                            width: 319.w,
                            decoration: BoxDecoration(
                              color: Colors.black,
                              borderRadius: BorderRadius.circular(12),
                            ),
                          )
                        ],
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Image.asset(
                            AssetsPath.spinnerImage,
                          ),
                          CommonElevatedButton(
                            width: 163.w,
                            label: "Spin Now",
                          )
                        ],
                      ),
                      // Positioned(
                      //   bottom: 100.h,
                      //   left: 30.w,
                      //   child: Container(
                      //     height: 60.h,
                      //     width: 250.w,
                      //     decoration: BoxDecoration(
                      //       gradient: LinearGradient(
                      //         begin: Alignment.topLeft,
                      //         end: Alignment.bottomRight,
                      //         colors: [
                      //           const Color(0xFFFFFFFF).withOpacity(0.60),
                      //           const Color(0xFFFFFFFF).withOpacity(0.10),
                      //         ],
                      //       ),
                      //       borderRadius: BorderRadius.circular(12),
                      //     ),
                      //     child: Column(
                      //       children: [
                      //         TextWidget(
                      //           textContent: 'Wohooo!',
                      //           tStyle: style.bold28PrimaryColor!.copyWith(
                      //             color: Colors.black,
                      //           ),
                      //         ),
                      //         TextWidget(
                      //           textContent: 'Earned 50 Mudras !!!',
                      //           tStyle: style.regular14!.copyWith(
                      //             color: Colors.black,
                      //           ),
                      //         ),
                      //       ],
                      //     ),
                      //   ),
                      // )
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
