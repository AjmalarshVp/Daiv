import 'dart:convert';

import 'package:daiv/module/media/presentation/screens/music/data/getPlayList_model.dart';
import 'package:daiv/module/media/presentation/screens/music/data/music_category.dart';
import 'package:daiv/module/media/presentation/screens/music/data/music_model.dart';
import 'package:daiv/module/media/presentation/screens/music/data/song_model.dart';
import 'package:daiv/module/media/presentation/screens/music/domain/gallery_repo_impl.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/music_list_args.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/play_list_args.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/bloc/music_bloc.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/widgets/play_list_widget.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../data/arati_model.dart';
import '../../data/artist_model.dart';
import '../../data/category_model.dart';
import '../../data/dailymix_model.dart';
import '../arguments/song_player_argumets.dart';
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
  final List<Category> categories = [
    Category(name: "Katha", image: "assets/png/katha_1.png"),
    Category(name: "Aarti", image: "assets/png/arati_1.png"),
    Category(name: "Bhajan", image: "assets/png/bhajan_1.png"),
    Category(name: "Chalisa", image: "assets/png/chalisaa_1.png"),
  ];

  final List<DailyMixModel> mixes = [
    DailyMixModel(
        image: "assets/png/mahadev_1.png",
        text: "Ragas to start your day",
        artist: "Aarav Nair"),
    DailyMixModel(
        image: "assets/png/mahadev_1.png",
        text: "Ragas to start your day",
        artist: "Aarav Nair"),
    DailyMixModel(
        image: "assets/png/mahadev_1.png",
        text: "Ragas to start your day",
        artist: "Aarav Nair"),
    DailyMixModel(
        image: "assets/png/mahadev_1.png",
        text: "Ragas to start your day",
        artist: "Aarav Nair"),
  ];

  final List<PopularAratiModel> aarti = [
    PopularAratiModel(imagePath: 'assets/png/song_1.png', aratiName: 'Arati 1'),
    PopularAratiModel(imagePath: 'assets/png/song_2.png', aratiName: 'Arati 2'),
    PopularAratiModel(imagePath: 'assets/png/song_3.png', aratiName: 'Arati 3'),
    PopularAratiModel(imagePath: 'assets/png/song_1.png', aratiName: 'Arati 1'),
    PopularAratiModel(imagePath: 'assets/png/song_2.png', aratiName: 'Arati 2'),
    PopularAratiModel(imagePath: 'assets/png/song_3.png', aratiName: 'Arati 3'),
  ];

  List<ArtistModel> artistList = [
    ArtistModel(
      imagePath: "assets/png/artist_1.png",
      artistname: "Artist One",
    ),
    ArtistModel(
      imagePath: "assets/png/artist_2.png",
      artistname: "Artist Two",
    ),
    ArtistModel(
      imagePath: "assets/png/artist_3.png",
      artistname: "Artist Three",
    ),
    ArtistModel(
      imagePath: "assets/png/artist_1.png",
      artistname: "Artist Four",
    ),
    ArtistModel(
      imagePath: "assets/png/artist_2.png",
      artistname: "Artist Five",
    ),
  ];

  String? selectedCategoryName;

  final Map<String, List<Map<String, String>>> musicData = {
    "Katha": [
      {
        "title": "Shiva Parvati Song",
        "artist": "Ashwika Singh",
        "image": "assets/png/mahadev_1.png"
      },
      {
        "title": "Shiva Parvati Song",
        "artist": "Ashwika Singh",
        "image": "assets/png/mahadev_1.png"
      },
    ],
    "Aarti": [
      {
        "title": "Shiva Parvati Song",
        "artist": "Ashwika Singh",
        "image": "assets/png/mahadev_1.png"
      },
      {
        "title": "Shiva Parvati Song",
        "artist": "Ashwika Singh",
        "image": "assets/png/mahadev_1.png"
      },
    ],
    "Bhajan": [
      {
        "title": "Shiva Parvati Song",
        "artist": "Ashwika Singh",
        "image": "assets/png/mahadev_1.png"
      },
      {
        "title": "Shiva Parvati Song",
        "artist": "Ashwika Singh",
        "image": "assets/png/mahadev_1.png"
      },
    ],
    "Chalisa": [
      {
        "title": "Shiva Parvati Song",
        "artist": "Ashwika Singh",
        "image": "assets/png/mahadev_1.png"
      },
      {
        "title": "Shiva Parvati Song",
        "artist": "Ashwika Singh",
        "image": "assets/png/mahadev_1.png"
      },
    ],
  };

  final jsonString = '''
  [
    {
            "id": 1,
            "title": "bombe",
            "thumbnailUrl":"https://t4.ftcdn.net/jpg/05/97/92/25/360_F_597922554_NchpW6uj35RPOI4yeJeT4ElPxIHbHJlx.jpg",
             "songUrl": "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3",
            "karaokeUrl": null,
            "albumThumbnailUrl": "https://cubera-rk-fandom-dev.s3.ap-south-1.amazonaws.com/song-service/albums/user_id_1/dr-rajkumar.jpg?response-content-disposition=attachment%3B%20filename%20%3D%22dr-rajkumar.jpg%22&X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20241205T103553Z&X-Amz-SignedHeaders=host&X-Amz-Expires=360&X-Amz-Credential=AKIAYS2NUZZMUMHQWW3E%2F20241205%2Fap-south-1%2Fs3%2Faws4_request&X-Amz-Signature=fb2a96b149b2c2a566f55dea07d7fce224c8fe3688439e515201ff53b91f161e",
            "albumName": "zara album",
            "artistName": "pen artist",
            "artistThumbnailUrl": "https://cubera-rk-fandom-dev.s3.ap-south-1.amazonaws.com/song-service/artists/user_id_1/dr-rajkumar%5B2%5D.jpg?response-content-disposition=attachment%3B%20filename%20%3D%22dr-rajkumar%5B2%5D.jpg%22&X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20241205T103553Z&X-Amz-SignedHeaders=host&X-Amz-Expires=360&X-Amz-Credential=AKIAYS2NUZZMUMHQWW3E%2F20241205%2Fap-south-1%2Fs3%2Faws4_request&X-Amz-Signature=c57084d04be0661e532bd67bd8b2619f57ed42d6ac6541e9163e0a5463650383",
            "songDuration": 0,
            "createdBy": 1,
            "createdAt": "2024-11-08T12:11:34.951679Z",
            "updatedAt": "2024-11-08T12:11:34.951679Z",
            "active": true
        }
  ]
  ''';
  List<Song> songs = [];
  late MusicBloc _musicBloc;
  List<MusicCategory> musicCategory = [];
  List<SongResponseList> songResponseList = [];
  List<SongResponseList> DailyMixSongs = [];
  bool isCategoryLoading = true;
  bool showCategoryMusic = false;
  bool isDailyMix = true;
  List<PlayListData> playlist = [];

  @override
  void initState() {
    _musicBloc = MusicBloc(repository: MusicRepositoryImpl())
      // ..add(FetchMusicCategory())
      ..add(GetDailyMixSong());
      // ..add(GetAlbumSongs())
      // ..add(GetArtist())
      // ..add(GetUserAllPlayList());
    songs = parseSongs(jsonString);

    super.initState();
  }

  List<Song> parseSongs(String jsonString) {
    final List<dynamic> jsonList = json.decode(jsonString);
    return jsonList.map((jsonItem) => Song.fromJson(jsonItem)).toList();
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
            print("...................................ajmal");
            print(DailyMixSongs);

          }
          if (state is UserPlaylist) {
            playlist = state.playList;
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

                    // CreatePlaylistWidget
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
                            onTap: () {
                            },
                            child: isDailyMix
                                ? const Center(
                                    child: CircularProgressIndicator(),
                                  )
                                : DailyMixWidget(mixes: DailyMixSongs)),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8.0, vertical: 8.0),
                        child: GestureDetector(
                            onTap: () {},
                            child: PopularAratiWidget(aratiList: aarti)),
                      ),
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
