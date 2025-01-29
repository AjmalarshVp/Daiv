import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/config/ui_themes/theme.dart';
import 'package:daiv/module/book_screen/domain/book_repository_impl.dart';
import 'package:daiv/module/book_screen/presentation/bloc/books_bloc.dart';
import 'package:daiv/module/book_screen/presentation/screen/arguments/chapter_list_screen_args.dart';
import 'package:daiv/module/game/presentation/widgets/card_button.dart';
import 'package:daiv/module/media/presentation/screens/music/domain/gallery_repo_impl.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/song_player_argumets.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/bloc/music_bloc.dart';
import 'package:daiv/module/media/presentation/widgets/bookscard.dart';
import 'package:daiv/module/media/presentation/widgets/dailymixcard.dart';
import 'package:daiv/module/profile/data/domain/profile_repository_impl.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_bloc.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_event.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_state.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/curr_user_model.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class MediaLandingPage extends StatefulWidget {
  const MediaLandingPage({super.key});

  @override
  State<MediaLandingPage> createState() => _MediaLandingPageState();
}

class _MediaLandingPageState extends State<MediaLandingPage> {
  late final ProfileBloc _bloc;
  final BooksBloc booksBloc = BooksBloc(BookRepositoryImpl());

  @override
  void initState() {
    super.initState();
    _bloc = ProfileBloc(profileRepository: ProfileRepository())
      ..add(FetchUserProfileEvent());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);
    return BlocProvider(
      create: (context) => _bloc,
      child: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          return CustomScaffold(
            backgroundColor: Colors.white,
            appBar: CustomAppBar(
              title: '',
              leadingWidth: 190.w,
              leadingWidget: GestureDetector(
                onTap: () {
                  context.push(Routes.profileLandingPage);
                },
                child: Row(
                  children: [
                    BlocBuilder<ProfileBloc, ProfileState>(
                      builder: (context, state) {
                        if (state is UserProfileFetchedState) {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              10.wGap,
                              if (state.userProfile.profilePicturePath != null)
                                CircleAvatar(
                                  radius: 23,
                                  backgroundImage: NetworkImage(
                                      state.userProfile.profilePicturePath),
                                )
                              else
                                const CircleAvatar(
                                  radius: 23,
                                  backgroundImage:
                                      AssetImage(AssetsPath.daivLogo),
                                ),
                            ],
                          );
                        }
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            10.wGap,
                            const CircleAvatar(
                              radius: 23,
                              backgroundImage: AssetImage(AssetsPath.daivLogo),
                            ),
                          ],
                        );
                      },
                    ),
                    10.wGap,
                    BlocBuilder<ProfileBloc, ProfileState>(
                      builder: (context, state) {
                        if (state is UserProfileFetchedState) {
                          return Text(
                            "Hi, ${state.userProfile.fullName ?? ''}",
                            style: Theme.of(context)
                                .extension<TextStyleThemeExtension>()
                                ?.medium16!
                                .copyWith(
                                  color: Colors.black,
                                ),
                          );
                        }
                        return Text(
                          "Hi, ",
                          style: Theme.of(context)
                              .extension<TextStyleThemeExtension>()
                              ?.medium16!
                              .copyWith(
                                color: Colors.black,
                              ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              notificationIcon: true,
              searchIcon: true,
              cartIcon: false,
              // action: [
              //   GestureDetector(
              //       onTap: () {
              //         context.push(Routes.globalSearchScreen);
              //       },
              //       child: CustomSvgIcons(icon: SvgIcons.searchIcon)),
              //   15.wGap,
              //   CustomSvgIcons(icon: SvgIcons.notificationIcon),
              //   15.wGap,
              // ],
            ),

            // CustomAppBar(
            //   backGroundColor: Colors.white,
            //   leadingWidth: 190.w,
            //   leadingWidget: GestureDetector(
            //     onTap: () {
            //       context.push(Routes.profileLandingPage).then((v) {
            //         _bloc.add(FetchUserProfileEvent());
            //       });
            //     },
            //     child: Row(
            //       children: [
            //         10.wGap,
            //         if (UserDetails.instance?.image?.isNotEmpty ?? false)
            //           CircleAvatar(
            //             radius: 23,
            //             backgroundImage:
            //                 NetworkImage(UserDetails.instance?.image ?? ''),
            //           )
            //         else
            //           const CircleAvatar(
            //             radius: 23,
            //             backgroundImage: AssetImage(AssetsPath.daivLogo),
            //           ),
            //         10.wGap,
            //         SizedBox(
            //           width: 120.w,
            //           child: Text(
            //             "Hi, ${(UserDetails.instance?.name ?? '')}",
            //             style: Theme.of(context)
            //                 .extension<TextStyleThemeExtension>()
            //                 ?.medium16!
            //                 .copyWith(
            //                     color: Colors.black,
            //                     overflow: TextOverflow.ellipsis),
            //           ),
            //         ),
            //       ],
            //     ),
            //   ),
            //   title: '',
            //   notificationIcon: true,
            //   searchIcon: true,
            //   cartIcon: true,
            // ),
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
                                    context.push(Routes.booksScreen).then((_) {
                                      booksBloc.add(
                                        GetContinueReadBooksEvent(),
                                      );
                                    });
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
                          BlocProvider(
                            create: (context) => booksBloc
                              ..add(
                                GetContinueReadBooksEvent(),
                              ),
                            child: BlocBuilder<BooksBloc, BooksState>(
                              builder: (context, state) {
                                if (state is ContinueReadBooksFetchedState) {
                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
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
                                                .extension<
                                                    TextStyleThemeExtension>()
                                                ?.bold16,
                                          ),
                                        ],
                                      ),
                                      10.hGap,
                                      SizedBox(
                                        height: 120.h,
                                        child: ListView.separated(
                                          shrinkWrap: true,
                                          itemCount: state.continueReadBooks
                                              .continueReadingResponses.length,
                                          scrollDirection: Axis.horizontal,
                                          itemBuilder: (ctx, idx) {
                                            final item = state.continueReadBooks
                                                .continueReadingResponses[idx];
                                            return BookButtonCard(
                                              onPressed: () {
                                                context.push(
                                                  Routes.chapterListScreen,
                                                  extra: ChapterScreenArgs(
                                                    bookName:
                                                        item.book?.bookName ??
                                                            '',
                                                    bookId: item.book?.bookId
                                                            .toString() ??
                                                        '',
                                                    continueChapter:
                                                        item.chapterId,
                                                  ),
                                                );
                                              },
                                              thumbnail:
                                                  item.book?.thumbnailUrl ?? '',
                                              bookname:
                                                  item.book?.bookName ?? '',
                                              author:
                                                  item.book?.authorName ?? '',
                                              chapters:
                                                  'Chapter ${item.chapterNumber.toString()}',
                                            );
                                          },
                                          separatorBuilder: (ctx, idx) =>
                                              20.wGap,
                                        ),
                                      ),
                                    ],
                                  );
                                }
                                return SizedBox(
                                  height: 130.h,
                                  child: const Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                );
                              },
                            ),
                          ),
                          24.hGap,
                          BlocProvider(
                            create: (context) =>
                                MusicBloc(repository: MusicRepositoryImpl())
                                  ..add(GetDailyMixSong()),
                            child: BlocBuilder<MusicBloc, MusicState>(
                              builder: (context, state) {
                                if (state is DailyMixSongListState) {
                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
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
                                                .extension<
                                                    TextStyleThemeExtension>()
                                                ?.bold16,
                                          ),
                                        ],
                                      ),
                                      10.hGap,
                                      ListView.separated(
                                        shrinkWrap: true,
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        itemCount: state.songs.length,
                                        itemBuilder: (ctx, idx) {
                                          final song = state.songs[idx];
                                          return DailyMixButtonCard(
                                            onPressed: () {
                                              context.push(
                                                Routes.songPlayerScreen,
                                                extra: SongPLayerArguments(
                                                  index: idx,
                                                  songs: state.songs,
                                                ),
                                              );
                                            },
                                            thumbnail:
                                                song.songImage?.filePath ?? '',
                                            songname: song.songName ?? '',
                                            artist:
                                                "Artist: ${song.singerName}",
                                          );
                                        },
                                        separatorBuilder: (ctx, idx) => 10.hGap,
                                      ),
                                    ],
                                  );
                                }
                                return SizedBox(
                                  height: 130.h,
                                  child: const Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
