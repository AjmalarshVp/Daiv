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
    final size = MediaQuery.sizeOf(context);
    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        leading: false,
        title: 'Media',
        action: [
          CustomSvgIcons(icon: SvgIcons.searchIcon),
          const SizedBox(width: 25), // Gap between icons
          CustomSvgIcons(icon: SvgIcons.notificationIcon),
          const SizedBox(width: 15), // Gap between icons
        ],
      ),
      body: SafeArea(
        child: Stack(
          children: [
            Image.asset(
              AssetsPath.signUpCover,
              fit: BoxFit.cover,
              width: double.maxFinite,
              height: size.height,
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: CardButton(
                            onPressed: () {
                              context.push(Routes.videoLandingPage);
                            },
                            buttonName: 'Videos',
                            buttonIcon: AssetsPath.videosicon,
                          ),
                        ),
                        5.wGap,
                        Expanded(
                          child: CardButton(
                            onPressed: () {
                              context.push(Routes.booksScreen);
                            },
                            buttonName: 'Books',
                            buttonIcon: AssetsPath.booksicon,
                          ),
                        ),
                        5.wGap,
                        Expanded(
                          child: CardButton(
                            onPressed: () {
                              context.push(Routes.communityLandingPage);
                            },
                            buttonName: 'Community',
                            buttonIcon: AssetsPath.communityicon,
                          ),
                        ),
                        5.wGap,
                        Expanded(
                          child: CardButton(
                            onPressed: () {
                              context.push(Routes.musicLandingPage);
                            },
                            buttonName: 'Music',
                            buttonIcon: AssetsPath.musicicon,
                          ),
                        ),
                      ],
                    ),
                    24.hGap,
                    Row(
                      children: [
                        SizedBox(
                          width: 25,
                          child: Image.asset(
                            "assets/png/Group 3.png",
                            fit: BoxFit.contain,
                          ),
                        ),
                        10.wGap,
                        Text(
                          "Continue reading",
                          style: themeData
                              .extension<TextStyleThemeExtension>()
                              ?.bold16,
                        ),
                      ],
                    ),
                    10.hGap,
                    SizedBox(
                      height: 120.h,
                      child: ListView.separated(
                        shrinkWrap: true,
                        itemCount: 10,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (ctx, idx) => BookButtonCard(
                          onPressed: () {},
                          thumbnail:
                              'https://www.bhagavad-gita.us/wp-content/uploads/2012/10/gita-02.jpg',
                          bookname: "Bagavath Gita in English",
                          author: "Anuradha paudwal",
                          chapters: "Chapter 2",
                        ),
                        separatorBuilder: (ctx, idx) => 20.wGap,
                      ),
                    ),
                    24.hGap,
                    Row(
                      children: [
                        SizedBox(
                          width: 25,
                          child: Image.asset(
                            "assets/png/Group 3.png",
                            fit: BoxFit.contain,
                          ),
                        ),
                        10.wGap,
                        Text(
                          "Daily mix",
                          style: themeData
                              .extension<TextStyleThemeExtension>()
                              ?.bold16,
                        ),
                      ],
                    ),
                    10.hGap,
                    ListView.separated(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: 10,
                      itemBuilder: (ctx, idx) => DailyMixButtonCard(
                        onPressed: () {},
                        thumbnail:
                            'https://i.pinimg.com/736x/5f/53/ee/5f53ee1daab0fbb804068d13717f8adc.jpg',
                        songname: "Ragas to start your Day",
                        artist: "Artist: Aarav Nair",
                      ),
                      separatorBuilder: (ctx, idx) => 10.hGap,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
