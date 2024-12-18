import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/arguments/video_argu.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/bloc/video_bloc.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/widgets/vedio_category.dart';
import 'package:daiv/module/media/presentation/widgets/catogary_button.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class VideoLandingPage extends StatefulWidget {
  const VideoLandingPage({super.key});

  @override
  State<VideoLandingPage> createState() => _VideoLandingPageState();
}

class _VideoLandingPageState extends State<VideoLandingPage> {
  final ValueNotifier<String> selectedIndex = ValueNotifier<String>('');
  final VideoBloc _bloc = VideoBloc();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        onBackPressed: () {
          if (selectedIndex.value.isEmpty) {
            context.pop();
          } else {}
        },
        title: 'Video',
        action: [
          CustomSvgIcons(
            icon: SvgIcons.searchIcon,
          ),
          25.wGap,
          CustomSvgIcons(
            icon: SvgIcons.notificationIcon,
          ),
          25.wGap,
          CustomSvgIcons(
            icon: SvgIcons.heartIcon,
            color: const Color(0xff67687C),
          ),
          15.wGap,
        ],
      ),
      body: SafeArea(
        child: BlocProvider(
          create: (context) => _bloc,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: ValueListenableBuilder(
                      valueListenable: selectedIndex,
                      builder: (context, val, _) {
                        return Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                CategoryButton(
                                  onPressed: () {
                                    selectedIndex.value = 'Aarti';
                                    _bloc.add(GetCategoryVideo());
                                  },
                                  buttonIcon: AssetsPath.aartiIcon,
                                  buttonName: 'Aarti',
                                  isSelected: (val == 'Aarti'),
                                ),
                                CategoryButton(
                                  onPressed: () {
                                    selectedIndex.value = 'Mantra';
                                  },
                                  buttonIcon: AssetsPath.mantraIcon,
                                  buttonName: 'Mantra',
                                  isSelected: (val == 'Mantra'),
                                ),
                                CategoryButton(
                                  onPressed: () {
                                    selectedIndex.value = 'Bhajan';
                                  },
                                  buttonIcon: AssetsPath.bhajanIcon,
                                  buttonName: 'Bhajan',
                                  isSelected: (val == 'Bhajan'),
                                ),
                              ],
                            ),
                            5.hGap,
                            Row(
                              children: [
                                CategoryButton(
                                  onPressed: () {
                                    selectedIndex.value = 'Shloka';
                                  },
                                  buttonIcon: AssetsPath.shalokhaIcon,
                                  buttonName: 'Shloka',
                                  isSelected: (val == 'Shloka'),
                                ),
                                CategoryButton(
                                  onPressed: () {
                                    selectedIndex.value = 'Spiritual Speakers';
                                    context.push(
                                      Routes.videoPlayerScreen,
                                      extra: VideoArguments(
                                        url:
                                            'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
                                        title: 'anyThing',
                                        isFav: false,
                                        id: 0,
                                      ),
                                    );
                                  },
                                  buttonIcon: AssetsPath.spritualIcon,
                                  buttonName: 'Spiritual Speakers',
                                  isSelected: (val == 'Spiritual Speakers'),
                                ),
                              ],
                            ),
                          ],
                        );
                      }),
                ),
                24.hGap,
                BlocBuilder<VideoBloc, VideoState>(
                  builder: (context, state) {
                    if (state is CategoryVideo) {
                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: 15.w),
                        child: SizedBox(
                          height: 590.h,
                          child: ListView.separated(
                            separatorBuilder: (context, i) {
                              return 12.hGap;
                            },
                            itemCount: 4,
                            itemBuilder: (_, index) {
                              return Container(
                                padding: EdgeInsets.only(right: 10.w),
                                height: 120.h,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      height: 120.h,
                                      width: 164.w,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        image: const DecorationImage(
                                          image: AssetImage(
                                            AssetsPath.yMari,
                                          ),
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                      padding: EdgeInsets.only(
                                          top: 82.h,
                                          bottom: 12.h,
                                          right: 12.w,
                                          left: 98),
                                      child: Container(
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          color: Colors.black,
                                          borderRadius:
                                              BorderRadius.circular(4),
                                        ),
                                        child: TextWidget(
                                          textContent: '05:30',
                                          tStyle: style.medium14!.copyWith(
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Column(
                                      children: [
                                        2.hGap,
                                        SizedBox(
                                          height: 36.h,
                                          width: 126.w,
                                          child: TextWidget(
                                            textContent:
                                                'Understanding Rahu  and Ketu',
                                            tAlign: TextAlign.left,
                                            overFlow: TextOverflow.ellipsis,
                                            maxLines: 2,
                                            tStyle: style.semiBold12!.copyWith(
                                              color: Colors.black,
                                            ),
                                          ),
                                        ),
                                        5.hGap,
                                        SizedBox(
                                          width: 126.w,
                                          child: TextWidget(
                                            textContent:
                                                'Vorem ipsum dolor sit amet, consectetur adipiscing elit.',
                                            tAlign: TextAlign.left,
                                            overFlow: TextOverflow.ellipsis,
                                            maxLines: 4,
                                            tStyle: style.regular11!.copyWith(
                                              color: const Color(0xff67687C),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    CustomSvgIcons(
                                      icon: SvgIcons.menuThreeDot,
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      );
                    } else {
                      return Column(
                        children: [
                          const VideoCategory(
                            categoryName: 'Continue Watching',
                          ),
                          24.hGap,
                          const VideoCategory(
                            showMore: true,
                            categoryName: 'Trending Videos',
                          ),
                          24.hGap,
                          const VideoCategory(
                            showMore: true,
                            categoryName: 'Mantra',
                          ),
                          24.hGap,
                          const VideoCategory(
                            showMore: true,
                            categoryName: 'Spiritual Speakers',
                          ),
                        ],
                      );
                    }
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
