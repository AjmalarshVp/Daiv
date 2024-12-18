import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/media/presentation/screens/videos/domain/video_repo_impl.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/bloc/video_bloc.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/widgets/recent_video_widget.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/widgets/trending_video_widget.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/widgets/vedio_category.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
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
  late VideoBloc _bloc;

  @override
  void initState() {
    _bloc = VideoBloc(VideoRepoImpl())..add(GetAllCategory());
    _bloc.add(GetAllRecentVideo());
    _bloc.add(GetAllTrendingVideo());

    super.initState();
  }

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
          } else {
            selectedIndex.value = '';
            _bloc.add(GetAllCategory());
            _bloc.add(GetAllTrendingVideo());
          }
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
                24.hGap,
                BlocBuilder<VideoBloc, VideoState>(
                  buildWhen: (pre, cur) {
                    return (cur is RecentVideosState);
                  },
                  builder: (context, state) {
                    if (state is RecentVideosState) {
                      return RecentVideoWidget(
                        categoryName: 'Continue Watching',
                        data: state.model,
                      );
                    } else {
                      return const SizedBox.shrink();
                    }
                  },
                ),
                24.hGap,
                BlocBuilder<VideoBloc, VideoState>(
                  buildWhen: (pre, cur) {
                    return (cur is TrendingVideosState);
                  },
                  builder: (context, state) {
                    if (state is TrendingVideosState) {
                      return TrendingVideoWidget(
                        showMore: true,
                        categoryName: 'Trending Videos',
                        data: state.model,
                      );
                    } else {
                      return const SizedBox.shrink();
                    }
                  },
                ),
                24.hGap,
                BlocBuilder<VideoBloc, VideoState>(
                  buildWhen: (pre, cur) {
                    return (cur is AllCategoryState);
                  },
                  builder: (context, state) {
                    if (state is AllCategoryState) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children:
                            List.generate(state.categoryModel.length, (index) {
                          return VideoCategory(
                            showMore: true,
                            categoryName: state.categoryModel[index].name,
                            id: state.categoryModel[index].id,
                          );
                        }),
                      );
                    } else {
                      return const SizedBox.shrink();
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
