import 'dart:convert';

import 'package:daiv/module/media/presentation/screens/music/data/album_model.dart';
import 'package:daiv/module/media/presentation/screens/music/data/getPlayList_model.dart';
import 'package:daiv/module/media/presentation/screens/music/data/music_category.dart';
import 'package:daiv/module/media/presentation/screens/music/data/music_model.dart';
import 'package:daiv/module/media/presentation/screens/music/data/song_model.dart';
import 'package:daiv/module/media/presentation/screens/music/domain/gallery_repo_impl.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/music_list_args.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/play_list_args.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/bloc/music_bloc.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/widgets/artist_widget.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/widgets/play_list_widget.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../data/artist_model.dart';

import '../widgets/aarti_widget.dart';
import '../widgets/category_card.dart';
import '../widgets/create_playlist.dart';
import '../widgets/dailymix_widget.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/widgets/music_list.dart';

class MusicLandingScreen extends StatefulWidget {
  const MusicLandingScreen({super.key});

  @override
  State<MusicLandingScreen> createState() => _MusicLandingScreenState();
}

class _MusicLandingScreenState extends State<MusicLandingScreen> {
  String? selectedCategoryName;

  late MusicBloc _musicBloc;
  List<MusicCategory> musicCategory = [];
  List<SongResponseList> songResponseList = [];
  List<SongResponseList> DailyMixSongs = [];
  bool isCategoryLoading = true;
  bool showCategoryMusic = false;
  bool isDailyMix = true;
  List<PlayListData> playlist = [];
  List<AlbumData> albumData = [];
  List<Content> artistData = [];
  bool isAlbumLoading = true;
  bool isArtistLoading = true;

  @override
  void initState() {
    _musicBloc = MusicBloc(repository: MusicRepositoryImpl())
      ..add(FetchMusicCategory())
      ..add(GetDailyMixSong())
      ..add(GetAlbumSongs())
      ..add(GetArtist())
      ..add(GetUserAllPlayList())
      ..add(GetAlbum())
      ..add(GetAllArtist());

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => _musicBloc,
      child: BlocListener<MusicBloc, MusicState>(
        listener: (context, state) {
          if (state is FetchMusicCategoryState) {
            musicCategory = state.musicCategory;
          }
          if (state is ShowLoadingIndicator) {
            isCategoryLoading = true;
          }
          if (state is HideLoadingIndicator) {
            isCategoryLoading = false;
          }
          if (state is FetchMusicCategoryByIdState) {
            showCategoryMusic = true;
            songResponseList = state.songResponseList;
          }
          if (state is DailyMixLoadingIndicator) {
            isDailyMix = true;
          }
          if (state is DailyMixHideLoadingIndicator) {
            isDailyMix = false;
          }
          if (state is DailyMixSongListState) {
            isDailyMix = false;
            DailyMixSongs = state.songs;
            print(DailyMixSongs);
          }
          if (state is UserPlaylist) {
            playlist = state.playList;
          }
          if (state is GetAlbumState) {
            isAlbumLoading = false;
            albumData = state.albumModel.content ?? [];
          }
          if (state is AlbumLoadingIndicator) {
            isAlbumLoading = true;
          }
          if (state is HideAlbumLoading) {
            isAlbumLoading = false;
          }
          if (state is GetArtistState) {
            artistData = state.artistMode.content ?? [];
          }
          if (state is ArtistLoadingIndicator) {
            isArtistLoading = true;
          }
          if (state is HideArtistLoading) {
            isArtistLoading = false;
          }
        },
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            title: const Text("Music"),
          ),
          body: SingleChildScrollView(
            child: BlocBuilder<MusicBloc, MusicState>(
              builder: (context, state) {
                return Column(
                  children: [
                    isCategoryLoading
                        ? const Center(
                            child: CircularProgressIndicator(),
                          )
                        : CategoryGrid(
                            categories: musicCategory,
                            onCategorySelected: (categoryName) {
                              print("categoryName........$categoryName");
                              _musicBloc.add(
                                  FetchMusicCategoryById(id: categoryName));
                              // setState(() {
                              //   selectedCategoryName = categoryName;
                              // });
                            },
                          ),
                    if (showCategoryMusic) ...[
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8.0, vertical: 8.0),
                        child: GestureDetector(
                          onTap: () {
                            // context.push(Routes.songPlayerScreen,
                            //     extra: SongPLayerArguments(index: 0, songs: songs));
                          },
                          child: MusicList(
                            categoryName: "",
                            musicData: songResponseList,
                          ),
                        ),
                      ),
                    ],
                    if (!showCategoryMusic) ...[
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8.0, vertical: 0.0),
                        child: playlist.isNotEmpty
                            ? PlayListWidget(playlist: playlist)
                            : GestureDetector(
                                onTap: () {
                                  context.push(Routes.createPlayList,
                                      extra: PlayListArgs());
                                },
                                child: const CreatePlaylistWidget()),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8.0, vertical: 8.0),
                        child: GestureDetector(
                            onTap: () {},
                            child: isDailyMix
                                ? const Center(
                                    child: CircularProgressIndicator(),
                                  )
                                : DailyMixWidget(mixes: DailyMixSongs)),
                      ),
                      albumData.isNotEmpty
                          ? isAlbumLoading
                              ? const Center(
                                  child: CircularProgressIndicator(),
                                )
                              : Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8.0, vertical: 8.0),
                                  child: GestureDetector(
                                      onTap: () {

                                      },
                                      child: PopularAratiWidget(
                                          aratiList: albumData)),
                                )
                          : const SizedBox(),
                      artistData.isNotEmpty
                          ? isArtistLoading
                              ? const Center(
                                  child: CircularProgressIndicator(),
                                )
                              : Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8.0, vertical: 8.0),
                                  child: GestureDetector(
                                      onTap: () {},
                                      child: ArtistWidget(
                                        artistList: artistData,
                                      )),
                                )
                          : const SizedBox(),
                    ]
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
