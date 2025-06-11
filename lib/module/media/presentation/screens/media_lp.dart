import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/config/ui_themes/theme.dart';
import 'package:daiv/core/network/auth_service.dart';
import 'package:daiv/module/astro/data/models/astro_panchang_model.dart';
import 'package:daiv/module/book_screen/domain/book_repository_impl.dart';
import 'package:daiv/module/book_screen/presentation/bloc/books_bloc.dart';
import 'package:daiv/module/book_screen/presentation/screen/arguments/chapter_list_screen_args.dart';
import 'package:daiv/module/game/presentation/widgets/card_button.dart';
import 'package:daiv/module/home_screen/presentation/screen/home_screen.dart';
import 'package:daiv/module/home_screen/presentation/widgets/greeting_header.dart';
import 'package:daiv/module/media/presentation/screens/music/domain/gallery_repo_impl.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/song_player_argumets.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/bloc/music_bloc.dart';
import 'package:daiv/module/media/presentation/widgets/bookscard.dart';
import 'package:daiv/module/media/presentation/widgets/dailymixcard.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_bloc.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_event.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_state.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/login_prompt_dialog.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

class MediaLandingPage extends StatefulWidget {
  const MediaLandingPage({super.key,this.panchangData, });
  final AstroPanchang? panchangData;
  @override
  State<MediaLandingPage> createState() => _MediaLandingPageState();
}

class _MediaLandingPageState extends State<MediaLandingPage> {
  final BooksBloc booksBloc = BooksBloc(BookRepositoryImpl());
  bool isSearchBarPinned = false;
  final ScrollController _scrollController = ScrollController();
  double getLocalizationsWidth(AppLocalizations appLocalization) {
    String text = appLocalization.unFollow;
    double baseWidth = 100;
    double extraWidth = text.length * 5;
    return baseWidth + extraWidth;
  }
  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      if (_scrollController.offset > 60 && !isSearchBarPinned) {
        setState(() => isSearchBarPinned = true);
      } else if (_scrollController.offset <= 60 && isSearchBarPinned) {
        setState(() => isSearchBarPinned = false);
      }
      // else {
      //   setState(() => isSearchBarPinned = false);
      // }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appLocalization = AppLocalizations.of(context)!;

    final size = MediaQuery.sizeOf(context);
    return BlocBuilder<ProfileBloc, ProfileState>(
      builder: (context, state) {
        return CustomScaffold(
          backgroundColor: Colors.white,
          body:SafeArea(
            child: CustomScrollView(
              controller: _scrollController,
              slivers: [
                SliverToBoxAdapter(child: GreetingHeader(userName: "....", isLoading: true,panchangData:widget.panchangData,)
                  // BlocBuilder<ProfileBloc, ProfileState>(
                  //   builder: (context, state) {
                  //     final name = state is UserProfileLoadedState
                  //         ? state.userProfile.fullName
                  //         : "User";
                  //     return GreetingHeader(userName: name);
                  //   },
                  // ),
                ),
                SliverPersistentHeader(
                  pinned: true,
                  delegate: SearchBarDelegate(isPinned: isSearchBarPinned),
                ),
                SliverToBoxAdapter(
                  child:Stack(
                    children: [
                      // Image.asset(
                      //   AssetsPath.signUpCover,
                      //   fit: BoxFit.cover,
                      //   width: double.maxFinite,
                      //   height: size.height,
                      // ),
                      Padding(
                        padding: const EdgeInsets.all(16.0),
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
                                      buttonName: appLocalization.videos,
                                      buttonIcon: AssetsPath.videosicon,
                                    ),
                                  ),
                                  5.wGap,
                                  Expanded(
                                    child: CardButton(
                                      onPressed: !AuthService.isLoggedIn
                                          ? () {
                                        showLoginPromptDialog(context);
                                      }
                                          : () {
                                        context
                                            .push(Routes.booksScreen)
                                            .then((_) {
                                          booksBloc.add(
                                            GetContinueReadBooksEvent(),
                                          );
                                        });
                                      },
                                      buttonName: appLocalization.books,
                                      buttonIcon: AssetsPath.booksicon,
                                    ),
                                  ),
                                  5.wGap,
                                   Expanded(
                                    child: CardButton(
                                      onPressed: !AuthService.isLoggedIn
                                          ? () {
                                        showLoginPromptDialog(context);
                                      }
                                          : () {
                                        context
                                            .push(Routes.communityLandingPage);
                                      },
                                      buttonName: appLocalization.community
                                          .replaceAll(" ", "\n"),
                                      buttonIcon: AssetsPath.communityicon,
                                    ),
                                  ),
                                  5.wGap,
                                   Expanded(
                                    child: CardButton(
                                      onPressed: () {
                                        context.push(Routes.musicLandingPage);
                                      },
                                      buttonName: appLocalization.music,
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
                                    print('-----------continue reading state----------');
                                    print(state);
                                    if (state is ContinueReadBooksFetchedState) {
                                      return Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              SizedBox(
                                                child: Image.asset(
                                                  AssetsPath.diyaImage,
                                                  fit: BoxFit.contain,
                                                  width: 30,
                                                  height: 30,
                                                ),
                                              ),
                                              5.wGap,
                                              Text(
                                                appLocalization.continueReading,
                                                style: themeData
                                                    .extension<TextStyleThemeExtension>()
                                                    ?.bold16
                                                    ?.copyWith(
                                                  fontFamily:"CabinetGrotesk",
                                                )
                                              ),
                                            ],
                                          ),
                                          15.hGap,
                                          if (state.continueReadBooks
                                              .continueReadingResponses.isEmpty)
                                            Container(
                                                padding: const EdgeInsets.all(10),
                                                height: 160.h,
                                                decoration: BoxDecoration(
                                                  border: Border.all(
                                                      color: const Color(0xffCD9738),
                                                      width: 1.4),
                                                  borderRadius:
                                                  BorderRadius.circular(12),
                                                ),
                                                child: Column(
                                                  mainAxisAlignment:
                                                  MainAxisAlignment.spaceAround,
                                                  children: [
                                                    Text(
                                                      appLocalization
                                                          .letTheWordsOfSages,
                                                      textAlign: TextAlign.center,
                                                      style: themeData
                                                          .extension<
                                                          TextStyleThemeExtension>()
                                                          ?.bold16,
                                                      maxLines: 3,
                                                      overflow: TextOverflow.ellipsis,
                                                    ),
                                                    CommonElevatedButton(
                                                      // width: 150,
                                                      width: getLocalizationsWidth(
                                                          appLocalization),

                                                      height: 35.h,
                                                      label: appLocalization
                                                          .exploreBooks,
                                                      onPressed: () {
                                                        context
                                                            .push(Routes.booksScreen)
                                                            .then((_) {
                                                          booksBloc.add(
                                                            GetContinueReadBooksEvent(),
                                                          );
                                                        });
                                                      },
                                                      labelTStyle: theme
                                                          .extension<
                                                          TextStyleThemeExtension>()!
                                                          .bold12!
                                                          .copyWith(
                                                          color: Colors.white,
                                                          fontSize: 13),
                                                    )
                                                  ],
                                                ))
                                          else
                                            Container(
                                              height: 128.h,
                                              child: ListView.separated(
                                                shrinkWrap: true,
                                                itemCount: state.continueReadBooks
                                                    .continueReadingResponses.length,
                                                scrollDirection: Axis.horizontal,
                                                itemBuilder: (ctx, idx) {
                                                  final item = state.continueReadBooks
                                                      .continueReadingResponses[idx];
                                                  return Padding(
                                                    padding:
                                                    const EdgeInsets.all(5.0),
                                                    child: BookButtonCard(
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
                                                      item.book?.thumbnailUrl ??
                                                          '',
                                                      bookname:
                                                      item.book?.bookName ?? '',
                                                      author:
                                                      item.book?.authorName ?? '',
                                                      chapters:
                                                      'Chapter ${item.chapterNumber.toString()}',
                                                    ),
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
                                child:  BlocBuilder<MusicBloc, MusicState>(
                                  builder: (context, state) {
                                    if (state is DailyMixSongListState) {
                                      return Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              SizedBox(
                                                width: 25,
                                                child: Image.asset(
                                                  AssetsPath.diyaImage,
                                                  fit: BoxFit.contain,
                                                ),
                                              ),
                                              5.wGap,
                                              Text(
                                                appLocalization.dailyDevotion,
                                                style: themeData
                                                    .extension<TextStyleThemeExtension>()
                                                    ?.bold16
                                                    ?.copyWith(
                                                  fontFamily:"CabinetGrotesk",
                                                ),
                                              )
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
                                                artist: appLocalization
                                                    .artist(song.singerName ?? ''),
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
                  // Stack(
                  //   children: [
                  //     // Image.asset(
                  //     //   AssetsPath.signUpCover,
                  //     //   fit: BoxFit.cover,
                  //     //   width: double.maxFinite,
                  //     //   height: size.height,
                  //     // ),
                  //     SafeArea(
                  //       child: Padding(
                  //         padding: const EdgeInsets.all(0.0),
                  //         child: Column(
                  //           children: [
                  //             Container(
                  //               alignment: Alignment.center,
                  //               decoration: BoxDecoration(
                  //                 color: Colors.white54,
                  //                 borderRadius: BorderRadius.circular(10),
                  //               ),
                  //               // padding: const EdgeInsets.all(3),
                  //               // child: TabBar(
                  //               //   tabAlignment: TabAlignment.fill,
                  //               //   controller: _tabController,
                  //               //   dividerColor: const Color(0xffF7F7F7).withOpacity(0.02),
                  //               //   labelColor: theme.primaryColor,
                  //               //   labelStyle:
                  //               //       theme.extension<TextStyleThemeExtension>()!.bold14,
                  //               //   unselectedLabelStyle: theme
                  //               //       .extension<TextStyleThemeExtension>()!
                  //               //       .bold14
                  //               //       ?.copyWith(color: const Color(0xFF8D8E9F)),
                  //               //   unselectedLabelColor: theme
                  //               //       .extension<BottomNavigationBarThemeData>()
                  //               //       ?.unselectedItemColor,
                  //               //   indicatorWeight: 0,
                  //               //   indicator: BoxDecoration(
                  //               //     border: Border.all(color: const Color(0xffF7F7F7)),
                  //               //     borderRadius: BorderRadius.circular(10),
                  //               //     color: Colors.white,
                  //               //     boxShadow: [
                  //               //       BoxShadow(
                  //               //         color: const Color(0xFF000000).withOpacity(0.14),
                  //               //         blurRadius: 3,
                  //               //         spreadRadius: 1,
                  //               //         offset: const Offset(0, 5),
                  //               //       ),
                  //               //     ],
                  //               //   ),
                  //               //   indicatorSize: TabBarIndicatorSize.tab,
                  //               //   indicatorColor: Colors.grey,
                  //               //   indicatorPadding: EdgeInsets.zero,
                  //               //   padding: EdgeInsets.zero,
                  //               //   labelPadding: EdgeInsets.zero,
                  //               //   onTap: (index) {
                  //               //     if (index == 1) {
                  //               //       // Check if the second tab is selected
                  //               //       final date =
                  //               //           selectedDate; // Ensure this is available in the scope
                  //               //       print("Fetching Panchang data for date: $date");
                  //               //
                  //               //       // Dispatch event to AstroBloc for fetching Panchang data
                  //               //       _bloc.add(FetchAstroPanchangEvent(date));
                  //               //     }
                  //               //   },
                  //               //   tabs: List.generate(
                  //               //     tabs.length,
                  //               //     (index) => Tab(
                  //               //       text: tabs[index],
                  //               //     ),
                  //               //   ),
                  //               // ),
                  //             ),
                  //             // 10.hGap,
                  //             // if (state is AstroPanchangLoadedState ||
                  //             //     state is AstroPredictionLoadedState)
                  //             const Expanded(
                  //               child: HeroScopeWidgets(),
                  //               // TabBarView(
                  //               //   controller: _tabController,
                  //               //   children: const [
                  //               //
                  //               //    PanchangWidget(),
                  //               // CalenderWidget()
                  //               //   ],
                  //               // ),
                  //             )
                  //             // else
                  //             //   const CircularProgressIndicator(),
                  //           ],
                  //         ),
                  //       ),
                  //     ),
                  //   ],
                  // ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
