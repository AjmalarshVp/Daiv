import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/seva/presentation/widgets/seva_category_widget.dart';
import 'package:daiv/module/seva/presentation/widgets/temple_explore_widget.dart';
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
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 180,
                width: size.width,
                decoration: BoxDecoration(
                    image: const DecorationImage(
                        image: AssetImage(
                          AssetsPath.sevaBanner,
                        ),
                        fit: BoxFit.fill),
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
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
                                  ?.bold14!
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
                            10.hGap,
                            Text("Use Code : Daiv20 ",
                                style: Theme.of(context)
                                    .extension<TextStyleThemeExtension>()
                                    ?.greyRegular10!
                                    .copyWith(color: Colors.grey, fontSize: 14))
                          ],
                        ),
                      ),
                      Positioned(
                        bottom: 10,
                        right: 20,
                        child: CommonElevatedButton(
                          label: "Book",
                          width: 100,
                          height: 40,
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
                height: size.height * 0.2, child: const SevaCategoryWidget()),
            const Padding(
              padding: EdgeInsets.only(left: 10, right: 10),
              child: CommonSeeMoreListTile(
                txt: 'Explore Temples',
                isSeeMore: true,
              ),
            ),

            SizedBox(
                height: size.height * 0.38, child: const TempleExploreWidget()),
          ],
        ),
      ),
    );
  }
}
