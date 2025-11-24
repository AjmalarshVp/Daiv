import 'dart:convert';
import 'package:daiv/core/network/auth_service.dart';
import 'package:daiv/module/media/presentation/screens/music/data/getPlayList_model.dart';
import 'package:daiv/module/media/presentation/screens/music/data/music_category.dart';
import 'package:daiv/module/media/presentation/screens/music/data/music_model.dart';
import 'package:daiv/module/media/presentation/screens/music/data/song_model.dart';
import 'package:daiv/module/media/presentation/screens/music/domain/gallery_repo_impl.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/music_list_args.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/play_list_args.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/bloc/music_bloc.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/screen/albums_artists_list_screen.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/widgets/music_list.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/widgets/play_list_widget.dart';
import 'package:daiv/module/seva/presentation/widgets/seva_category_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/login_prompt_dialog.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import '../../../../../../../utils/constants/assets_path.dart';
import '../../data/album_model.dart' as album;
import '../../data/artist_model.dart' as artist;
import '../widgets/aarti_widget.dart';
import '../widgets/category_card.dart';
import '../widgets/create_playlist.dart';
import '../widgets/dailymix_widget.dart';

class MusicLandingScreen extends StatefulWidget {
  const MusicLandingScreen({super.key});

  @override
  State<MusicLandingScreen> createState() => _MusicLandingScreenState();
}

class _MusicLandingScreenState extends State<MusicLandingScreen> {
  late MusicBloc _musicBloc;
  List<MusicCategory> musicCategory = [];
  List<SongResponseList> songResponseList = [];
  int? selectedTab;
  List<SongResponseList> dailyMixSongs = [];
  bool isCategoryLoading = true;
  bool showCategoryMusic = false;
  bool isDailyMix = true;
  List<PlayListData> playlist = [];
  album.AlbumModel? albums;
  artist.ArtistModel? artists;

  @override
  void initState() {
    _musicBloc = MusicBloc(repository: MusicRepositoryImpl())
      ..add(FetchMusicCategory())
      ..add(GetDailyMixSong())
      ..add(GetAlbumSongs())
      ..add(GetArtist())
      ..add(GetUserAllPlayList());

    super.initState();
  }

  List<Song> parseSongs(String jsonString) {
    final List<dynamic> jsonList = json.decode(jsonString);
    return jsonList.map((jsonItem) => Song.fromJson(jsonItem)).toList();
  }

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => _musicBloc),
        BlocProvider(create: (context) => _musicBloc),
      ],
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              AssetsPath.commonBg,
              fit: BoxFit.cover,
            ),
          ),
          Scaffold(
            backgroundColor: Colors.transparent,
            appBar: CustomAppBar(
              title: appLocalization.music,
              notificationIcon: true,
              searchIcon: false,
              favIcon: true,
            ),
            body: SingleChildScrollView(
              child: BlocBuilder<MusicBloc, MusicState>(
                builder: (context, state) {
                  if(state is DailyMixSongListState){
                      dailyMixSongs = state.songs;
                      isDailyMix = false;
                  }

                  if (state is FetchMusicCategoryState) {
                      musicCategory = state.musicCategory;
                      isCategoryLoading = false;
                  } else if (state is ShowLoadingIndicator) {
                      isCategoryLoading = true;
                  } else if (state is HideLoadingIndicator) {
                      isCategoryLoading = false;
                  }
                  if (state is FetchPopularAlbumsState) {
                      albums = state.albums;
                  }
                  if (state is FetchArtistsState) {
                      artists = state.artists;
                  }
                  if (state is FetchMusicCategoryByIdState) {
                    songResponseList = [];

                    songResponseList = state.songResponseList;
                     // if(songResponseList.isNotEmpty){
                      showCategoryMusic = true;
                     // }
                    isCategoryLoading = false;

                  }
                  // else if (state is ShowLoadingIndicator) {
                  //   isCategoryLoading = true;
                  // } else if (state is HideLoadingIndicator) {
                  //   isCategoryLoading = false;
                  // }


                  return Column(
                    children: [
                      SingleChildScrollView(
                        child: BlocBuilder<MusicBloc, MusicState>(
                          builder: (context, state) {
                            return Column(
                              children: [
                                isCategoryLoading
                                    ? const Center(
                                  child: CircularProgressIndicator(),
                                )
                                    : Visibility(
                                  visible: musicCategory.isNotEmpty,
                                  child: CategoryGrid(
                                    selectedId: selectedTab,
                                    categories: musicCategory,
                                    onCategorySelected: (categoryName,index) {
                                      _musicBloc.add(
                                          FetchMusicCategoryById(id: categoryName));
                                      selectedTab= index;
                                    },

                                  ),
                                ),
                                // CreatePlaylistWidget
                                if (showCategoryMusic && songResponseList.isNotEmpty) ...[
                                   MusicList(
                                    categoryName: "",
                                    musicData: songResponseList,
                                  ),
                                ],
                                if(showCategoryMusic &&songResponseList.isEmpty)...[
                                  const    Padding(
                                  padding:  EdgeInsets.only(top:100.0),
                                  child:   Center(child: Text("No Songs Found!")),
                                )

                                ],


                                if (!showCategoryMusic) ...[
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16.0, vertical: 8.0),
                                    child: playlist.isNotEmpty
                                        ? PlayListWidget(playlist: playlist)
                                        : GestureDetector(
                                        onTap: !AuthService.isLoggedIn
                                            ? () => showLoginPromptDialog(context)
                                            : () {
                                          context.push(Routes.createPlayList,
                                              extra: PlayListArgs());
                                        },
                                        child: const CreatePlaylistWidget()),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16.0, vertical: 0.0),
                                    child: isDailyMix
                                        ? const Center(
                                      child: CircularProgressIndicator(),
                                    )
                                        : DailyMixWidget(mixes: dailyMixSongs),
                                  ),
                                  if (albums != null && artists != null)
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 8.0, vertical: 8.0),
                                      child: PopularAlbumsWidget(albums: albums!,artists:artists!),
                                    ),
                                  if (artists != null)
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 20, vertical: 20),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          CommonSeeMoreListTile(
                                            txt: appLocalization.popularArtist,
                                            isSeeMore: true,
                                            onTap: () {
                                              context.push(Routes.albumsArtistsListScreen,
                                                  extra: AlbumsArtistListArgs(
                                                    null,
                                                    artists,
                                                    appLocalization.popularArtist,
                                                    false,
                                                  ));
                                            },
                                            seeMoreText: appLocalization.seeMore,
                                          ),
                                          const SizedBox(height: 12),
                                          SizedBox(
                                            height: 120,
                                            child: ListView.builder(
                                              shrinkWrap: true,
                                              scrollDirection: Axis.horizontal,
                                              itemCount: artists?.content.length ?? 0,
                                              itemBuilder: (context, index) {
                                                final artist = artists?.content[index];
                                                return GestureDetector(
                                                  onTap: () {
                                                    context.push(
                                                      Routes.musicListPage,
                                                      extra: MusicListArgs(
                                                          appBarName:
                                                          artist?.singerName ?? '',
                                                          songs:artist?.songResponseList ?? [],
                                                          showArtistName: false),
                                                    );
                                                  },
                                                  child: Container(
                                                    margin:
                                                    const EdgeInsets.only(right: 12.0),
                                                    width: 120,
                                                    height: 120,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                      BorderRadius.circular(8),
                                                      image: DecorationImage(
                                                        image: NetworkImage(
                                                            artist?.singerImage?.filePath ??
                                                                ''),
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                    child: Stack(
                                                      children: [
                                                        Positioned(
                                                          bottom: 8,
                                                          left: 8,
                                                          child: Text(
                                                            artist?.singerName ?? '',
                                                            maxLines: 2,
                                                            overflow: TextOverflow.ellipsis,
                                                            style: const TextStyle(
                                                              color: Colors.white,
                                                              fontWeight: FontWeight.bold,
                                                              fontSize: 14,
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                ]
                              ],
                            );
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}





