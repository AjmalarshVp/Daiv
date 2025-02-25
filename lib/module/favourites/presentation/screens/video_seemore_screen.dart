import 'package:daiv/common_import.dart';
import 'package:daiv/module/favourites/domain/fav_repo_impl.dart';
import 'package:daiv/module/favourites/presentation/bloc/fav_bloc.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/arguments/video_argu.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:daiv/utils/extensions/sec_to_time.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

class VideoSeeMoreScreen extends StatefulWidget {
  const VideoSeeMoreScreen({
    super.key,
  });

  @override
  State<VideoSeeMoreScreen> createState() => _VideoSeeMoreScreenState();
}

class _VideoSeeMoreScreenState extends State<VideoSeeMoreScreen> {
  late FavBloc _bloc;

  @override
  void initState() {
    _bloc = FavBloc(FavRepoImpl())..add(GetFavVideos());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    return CustomScaffold(
      appBar: CustomAppBar(title: appLocalization.videos),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  children: [
                    BlocProvider(
                      create: (context) => _bloc,
                      child: BlocBuilder<FavBloc, FavState>(
                        builder: (context, state) {
                          if (state is FavVideosState) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: state.data.map((video) {
                                return GestureDetector(
                                  onTap: () {
                                    context.push(
                                      Routes.videoPlayerScreen,
                                      extra: VideoArguments(
                                        url: video.videoUrl,
                                        title: video.title,
                                        desc: video.description,
                                        isFav: video.favourite,
                                        id: video.id,
                                      ),
                                    );
                                  },
                                  child: Padding(
                                    padding:
                                        const EdgeInsets.only(bottom: 16.0),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          width: 164.w,
                                          height: 120.h,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            image: DecorationImage(
                                              image: NetworkImage(
                                                  video.thumbNailUrl),
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          child: Align(
                                            alignment: Alignment.bottomRight,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.all(8.0),
                                              child: Container(
                                                height: 26,
                                                width: 54,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(4),
                                                  color: Colors.black,
                                                ),
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: 8.w,
                                                    vertical: 4.h),
                                                child: Text(
                                                  SecToTime.formatSecondsToTime(
                                                      video.durationInSecs),
                                                  style: const TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        5.wGap,
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                SizedBox(
                                                  height: 36,
                                                  width: 116,
                                                  child: Text(
                                                    video.title,
                                                    textAlign: TextAlign.left,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    maxLines: 2,
                                                    style: const TextStyle(
                                                      fontFamily: 'Manrope',
                                                      fontSize: 13,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                ),
                                                26.wGap,
                                                CustomSvgIcons(
                                                  onTap: () => _bloc.add(
                                                      LikeUnLikeVideo(
                                                          id: video.id)),
                                                  icon: SvgIcons.favoriteheart,
                                                ),
                                              ],
                                            ),
                                            12.hGap,
                                            SizedBox(
                                              height: 36.h,
                                              width: 116.w,
                                              child: Text(
                                                video.description,
                                                textAlign: TextAlign.left,
                                                overflow: TextOverflow.ellipsis,
                                                maxLines: 2,
                                                style: const TextStyle(
                                                  fontFamily: 'Manrope',
                                                  fontSize: 11,
                                                  color: Color(0xff67687C),
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              }).toList(),
                            );
                          } else {
                            return const SizedBox.shrink();
                          }
                        },
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
