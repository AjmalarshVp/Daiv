import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';

class SevaLandingScreen extends StatefulWidget {
  const SevaLandingScreen({super.key});

  @override
  State<SevaLandingScreen> createState() => _SevaLandingScreenState();
}

class _SevaLandingScreenState extends State<SevaLandingScreen> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return CustomScaffold(
      appBar: AppBar(
        leadingWidth: 180,
        leading: Row(
          children: [
            10.wGap,
            const CircleAvatar(
              radius: 23,
              backgroundImage: AssetImage(AssetsPath.homeCate),
            ),
            10.wGap,
            Text(
              "Hi, Ashwika,",
              style: Theme.of(context)
                  .extension<TextStyleThemeExtension>()
                  ?.medium16!
                  .copyWith(
                    color: Colors.black,
                  ),
            )
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // SizedBox(
            //   height: 120,
            // ),
            Container(
              height: 170,
              width: size.width,
              decoration: BoxDecoration(color: Colors.red),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Stack(
                  children: [
                    Container(
                      width: size.width / 2 - 20,
                      // color: Colors.grey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Book a Seva and ",
                            style: Theme.of(context)
                                .extension<TextStyleThemeExtension>()
                                ?.medium20!
                                .copyWith(color: Colors.white, fontSize: 25),
                          ),
                          RichText(
                            textAlign: TextAlign.start,
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Get ',
                                  style: Theme.of(context)
                                      .extension<TextStyleThemeExtension>()
                                      ?.medium20!
                                      .copyWith(
                                          color: Colors.white, fontSize: 22),
                                ),
                                TextSpan(
                                  text: '20%',
                                  style: Theme.of(context)
                                      .extension<TextStyleThemeExtension>()
                                      ?.medium20!
                                      .copyWith(
                                          color: Colors.white, fontSize: 27),
                                ),
                                TextSpan(
                                  text: ' off ',
                                  style: Theme.of(context)
                                      .extension<TextStyleThemeExtension>()
                                      ?.medium20!
                                      .copyWith(
                                          color: Colors.white, fontSize: 20),
                                ),
                              ],
                            ),
                          ),
                          Text("Use Code : Daiv20 ",
                              style: Theme.of(context)
                                  .extension<TextStyleThemeExtension>()
                                  ?.greyRegular10)
                        ],
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: CommonElevatedButton(
                        label: "Book",
                        width: 90,
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
