import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:daiv/module/media/presentation/screens/music/data/song_model.dart';
import 'package:daiv/module/media/presentation/screens/music/domain/gallery_repo_impl.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/play_list_args.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/song_player_argumets.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/bloc/music_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'bottom_sheet.dart';

class MusicList extends StatefulWidget {
  final String categoryName;
  final List<SongResponseList> musicData;

  const MusicList({
    Key? key,
    required this.categoryName,
    required this.musicData,
  }) : super(key: key);

  @override
  State<MusicList> createState() => _MusicListState();
}

class _MusicListState extends State<MusicList> {
  late MusicBloc musicBloc;

  @override
  void initState() {
    musicBloc = MusicBloc(repository: MusicRepositoryImpl());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: musicBloc,
      child: ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: widget.musicData.length,
        itemBuilder: (context, index) {
          final music = widget.musicData[index];
          return GestureDetector(
            onTap: () {
              context.push(Routes.songPlayerScreen,
                  extra:
                      SongPLayerArguments(index: 0, songs: widget.musicData));
            },
            child: Container(
              width: 343,
              height: 67,
              padding: const EdgeInsets.all(8.0),
              margin: const EdgeInsets.symmetric(vertical: 6.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                // color: Colors.grey[200], // You can change the color as per your design
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      music.songImage?.filePath??"",
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 10),
                  // Space between image and text

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          music.songName ?? "",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Artist: ${music.singerName}',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),

                  GestureDetector(
                    onTap: () {
                      showOptions(
                          context: context,
                          showAddToQueue: false,
                          onAddToQueueTap: () {},
                          onAddToFavouritesTap: () {
                            musicBloc.add(AddToSongFav(
                                songId: widget.musicData[index].id ?? 0));
                            Navigator.pop(context);
                          },
                          onShareTap: () {
                            print('Share tapped');
                          },
                          onAddToPlayListTap: () {
                            context.push(Routes.createPlayList,
                                extra: PlayListArgs(
                                    songId: widget.musicData[index].id ?? 0));
                          },
                          isFav: widget.musicData[index].favourite ?? false);
                    },
                    child: Container(
                      width: 50,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child:
                            CustomSvgIcons(icon: SvgIcons.horizontalThreeDots),
                      ),
                    ),
                  ),
                  // PopupMenuButton<String>(
                  //   onSelected: (String value) {
                  //     showOptions(
                  //       context: context,
                  //       showAddToQueue: true,
                  //       onAddToQueueTap: () {
                  //         print('Add to Queue tapped');
                  //       },
                  //       onAddToFavouritesTap: () {
                  //         print('Add to Favourites tapped');
                  //       },
                  //       onShareTap: () {
                  //         print('Share tapped');
                  //       },
                  //     );
                  //   },
                  //   itemBuilder: (BuildContext context) {
                  //     return [];
                  //   },
                  // ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
