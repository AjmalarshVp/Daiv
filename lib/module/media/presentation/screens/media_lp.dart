import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/config/ui_themes/theme.dart';
import 'package:daiv/module/game/presentation/widgets/card_button.dart';
import 'package:daiv/module/media/presentation/widgets/bookscard.dart';
import 'package:daiv/module/media/presentation/widgets/dailymixcard.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:go_router/go_router.dart';

class MediaLandingPage extends StatefulWidget {
  const MediaLandingPage({super.key});

  @override
  State<MediaLandingPage> createState() => _MediaLandingPageState();
}

class _MediaLandingPageState extends State<MediaLandingPage> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Media',
        action: [
          CustomSvgIcons(icon: SvgIcons.searchIcon),
          const SizedBox(width: 25), // Gap between icons
          CustomSvgIcons(icon: SvgIcons.notificationIcon),
          const SizedBox(width: 15), // Gap between icons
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
                      onPressed: () {
                        context.push(Routes.videoLandingPage);
                      },
                      buttonName: 'Videos',
                      buttonIcon: AssetsPath.videosicon,
                    ),
                    CardButton(
                      onPressed: () {
                        context.push(Routes.booksScreen);
                      },
                      buttonName: 'Books',
                      buttonIcon: AssetsPath.booksicon,
                    ),
                    CardButton(
                      onPressed: () {

                        context.push(Routes.communityLandingPage);
                      },
                      buttonName: 'Community',
                      buttonIcon: AssetsPath.communityicon,
                    ),
                    CardButton(
                      onPressed: () {
                        context.push(Routes.musicLandingPage);
                      },
                      buttonName: 'Music',
                      buttonIcon: AssetsPath.musicicon,
                    ),
                  ],
                ),
                24.hGap,
                Row(
                  children: [
                    10.wGap,
                    SizedBox(
                        width: 25,
                        child: Image.asset(
                          "assets/png/Group 3.png",
                          fit: BoxFit.contain,
                        )),
                    10.wGap,
                    Text(
                      "Continue reading",
                      style: themeData
                          .extension<TextStyleThemeExtension>()
                          ?.bold18!
                          .copyWith(color: Colors.black),
                    ),
                  ],
                ),
                10.hGap,

                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      BookButtonCard(
                        onPressed: () {},
                        thumbnail: AssetsPath.god1,
                        bookname: "Bagavath Gita in English",
                        author: "Anuradha paudwal",
                        chapters: "Chapter 2",
                      ),
                      10.wGap,
                      BookButtonCard(
                        onPressed: () {},
                        thumbnail: AssetsPath.god2,
                        bookname: "Bagavath Gita in English",
                        author: "Anuradha paudwal",
                        chapters: "Chapter 3",
                      ),
                    ],
                  ),
                ),
                // SizedBox(
                //   height: 20,
                // ),
                24.hGap,
                Row(
                  children: [
                    10.wGap,
                    SizedBox(
                        width: 25,
                        child: Image.asset(
                          "assets/png/Group 3.png",
                          fit: BoxFit.contain,
                        )),
                    20.wGap,
                    Text(
                      "Daily mix",
                      style: themeData
                          .extension<TextStyleThemeExtension>()
                          ?.bold18!
                          .copyWith(color: Colors.black),
                    ),
                  ],
                ),

                10.hGap,
                SizedBox(
                  height: 400,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        DailyMixButtonCard(
                          onPressed: () {},
                          thumbnail: AssetsPath.god3,
                          songname: "Ragas to start your Day",
                          artist: "Artist: Aarav Nair",
                        ),
                        const SizedBox(height: 10),
                        DailyMixButtonCard(
                          onPressed: () {},
                          thumbnail: AssetsPath.god3,
                          songname: "Ragas to start your Day",
                          artist: "Artist: Aarav Nair",
                        ),
                        const SizedBox(height: 10),
                        DailyMixButtonCard(
                          onPressed: () {},
                          thumbnail: AssetsPath.god3,
                          songname: "Ragas to start your Day",
                          artist: "Artist: Aarav Nair",
                        ),
                        const SizedBox(height: 10),
                        DailyMixButtonCard(
                          onPressed: () {},
                          thumbnail: AssetsPath.god3,
                          songname: "Ragas to start your Day",
                          artist: "Artist: Aarav Nair",
                        ),
                        const SizedBox(height: 10),
                        DailyMixButtonCard(
                          onPressed: () {},
                          thumbnail: AssetsPath.god3,
                          songname: "Ragas to start your Day",
                          artist: "Artist: Aarav Nair",
                        ),
                        const SizedBox(height: 10),
                        DailyMixButtonCard(
                          onPressed: () {},
                          thumbnail: AssetsPath.god3,
                          songname: "Ragas to start your Day",
                          artist: "Artist: Aarav Nair",
                        ),
                        const SizedBox(height: 10),
                        DailyMixButtonCard(
                          onPressed: () {},
                          thumbnail: AssetsPath.god3,
                          songname: "Ragas to start your Day",
                          artist: "Artist: Aarav Nair",
                        ),
                      ],
                    ),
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
