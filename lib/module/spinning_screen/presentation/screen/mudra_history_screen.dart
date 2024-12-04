import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/authentication/presentation/screens/authentication_screen.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';

class MudraHistoryScreen extends StatefulWidget {
  const MudraHistoryScreen({super.key});

  @override
  State<MudraHistoryScreen> createState() => _MudraHistoryScreenState();
}

class _MudraHistoryScreenState extends State<MudraHistoryScreen> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: CustomAppBar(
        title: "Madras",
        backGroundColor: Colors.white,
      ),
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage(AssetsPath.bg), fit: BoxFit.cover)),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // 100.hGap,
              Image.asset(
                AssetsPath.mudraTopCoin,
                fit: BoxFit.contain,
                height: 220,
                width: MediaQuery.of(context).size.width,
              ),
              Text(
                "Mudras ",
                style: theme.extension<TextStyleThemeExtension>()?.bold14,
              ),
              Text(
                "Available",
                style: theme.extension<TextStyleThemeExtension>()?.bold14,
              ),
              Text(
                "315",
                style: theme.extension<TextStyleThemeExtension>()?.bold26,
              ),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 19),
                    child: Text(
                      "Mudra History",
                      style:
                          theme.extension<TextStyleThemeExtension>()?.medium16,
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(right: 10, left: 10),
                child: SizedBox(
                  height: size.height * 0.8,
                  child: ListView.separated(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) => Padding(
                      padding: const EdgeInsets.all(0.0),
                      child: Container(
                        margin: EdgeInsets.only(right: 10, left: 10, top: 10),
                        height: 100,
                        width: 300,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color:
                                    const Color(0xFF000000).withOpacity(0.14),
                                blurRadius: 3,
                                spreadRadius: 1,
                                offset: const Offset(0, 5),
                              ),
                            ]),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Bhagya Chakra",
                                    style: theme
                                        .extension<TextStyleThemeExtension>()
                                        ?.bold14,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 5),
                                    child: Image.asset(
                                      AssetsPath.mudraCoin,
                                      height: 30,
                                      width: 35,
                                      fit: BoxFit.cover,
                                    ),
                                  )
                                ],
                              ),
                              Row(
                                children: [
                                  20.wGap,
                                  Container(
                                      width: size.width * 0.5,
                                      child: Text(
                                        "You earned 50 Mudras on Bagyachakra",
                                        textAlign: TextAlign.center,
                                        style: theme
                                            .extension<
                                                TextStyleThemeExtension>()
                                            ?.medium13,
                                      )),
                                  Spacer(),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 5),
                                    child: Text(
                                      "50 +",
                                      style: theme
                                          .extension<TextStyleThemeExtension>()
                                          ?.medium11!
                                          .copyWith(color: Color(0xff9BB345)),
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                    separatorBuilder: (BuildContext context, int index) {
                      return SizedBox(
                        height: 0,
                      );
                    },
                    itemCount: 5,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
