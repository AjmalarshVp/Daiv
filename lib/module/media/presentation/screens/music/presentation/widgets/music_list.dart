import 'package:daiv/core/network/auth_service.dart';
import 'package:daiv/module/favourites/data/music_model.dart';
import 'package:daiv/module/media/presentation/screens/music/data/album_model.dart';
import 'package:daiv/module/media/presentation/screens/music/data/artist_model.dart'
    as artist;
import 'package:daiv/module/media/presentation/screens/music/data/song_model.dart';
import 'package:daiv/module/media/presentation/screens/music/domain/gallery_repo_impl.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/play_list_args.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/song_player_argumets.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/bloc/music_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/login_prompt_dialog.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';
import 'package:daiv/module/media/presentation/screens/music/data/album_model.dart'
    as album;
import 'bottom_sheet.dart';

class MusicList extends StatefulWidget {
  final String categoryName;
  final List<dynamic> musicData;
  final bool showArtistName;
  final bool addToPlaylist;
  final int? playListId;
  final MusicBloc? musicBloc;

  const MusicList({
    super.key,
    required this.categoryName,
    required this.musicData,
    this.musicBloc,
    this.showArtistName = true,
    this.addToPlaylist = true,
    this.playListId,
  });

  @override
  State<MusicList> createState() => _MusicListState();
}

class _MusicListState extends State<MusicList> {
  bool _isSharing = false;
  late MusicBloc musicBloc;
  List<bool> isFavList = [];
  artist.SingerImage? artists;
  @override
  void initState() {
    musicBloc =
        widget.musicBloc ?? MusicBloc(repository: MusicRepositoryImpl());
    for (var i in widget.musicData) {
      isFavList.add(i.favourite!);
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    print("..First..........${widget.musicData.length}");
    print('sanjay---------');
    print(widget.musicData);
    print(widget.musicData[0].songImage.filePath);
    final appLocalizations = AppLocalizations.of(context)!;
    return BlocProvider.value(
      value: musicBloc,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min, // <- Important!
          children: [
          widget.musicData !=[]?  Padding(
              padding: const EdgeInsets.all(16.0),
              child: ListView.builder(
                shrinkWrap: true, // <- Important!
                physics:
                    NeverScrollableScrollPhysics(), // <- Prevent nested scroll
                itemCount: widget.musicData.length,
                itemBuilder: (context, index) {
                  final music = widget.musicData[index];
                  final album = artist.Content;
                  return  GestureDetector(
                    onTap: () {
                      print("try to playing song");
                      print('--------music data------');
                      print(music);
                      context.push(
                        Routes.songPlayerScreen,
                        extra: SongPLayerArguments(
                          index: index,
                          songs: widget.musicData,
                        ),
                      );
                    },
                    child: Container(
                      width: 343.w,
                      height: 70.h,
                      padding: const EdgeInsets.all(8.0),
                      margin: const EdgeInsets.symmetric(vertical: 6.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(11),
                      ),
                      child: Row(
                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      width: 51.w,
                                      height: 51.h,
                                      decoration:  BoxDecoration(
                                          borderRadius: BorderRadius.circular(8),
                                          image: DecorationImage(
                                              image: NetworkImage(
                                                  widget.musicData[index].songImage.filePath ??   "https://www.savisingingactor.com/wp-content/uploads/2014/08/musicnotes-thumb-400x400-335656.jpg"),
                                              fit: BoxFit
                                                  .fill)
                                      ),
                                    ),
                                    8.wGap,
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          music.songName ?? "",
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        if (widget.showArtistName)
                                          Text(
                                            '${music.singerName}',
                                            style: const TextStyle(
                                              fontSize: 14,
                                              color: Colors.grey,
                                            ),
                                          ),
                                      ],
                                    ),

                                  ],

                                ),

                              ],
                            ),
                          ),
                          BlocListener<MusicBloc, MusicState>(
                            // listenWhen: (pre, cur) {
                            //   return (cur is SongLikedState);
                            // },
                            listener: (context, state) {
                              // if (state is SongLikedState) {
                              //   isFavList[index] = state.data;
                              //   if (isFavList[index]) {
                              //     CustomSnackBar(
                              //             context: context,
                              //             message: appLocalizations.addedToFavorites)
                              //         .showSuccess();
                              //   } else {
                              //     CustomSnackBar(
                              //             context: context,
                              //             message:
                              //                 appLocalizations.removedFromFavorites)
                              //         .showSuccess();
                              //   }
                              // }
                            },
                            child: GestureDetector(
                              onTap: !AuthService.isLoggedIn
                                  ? () => showLoginPromptDialog(context)
                                  : () async {
                                      final value = await showOptions(
                                        songId: music.id!,
                                        musicBloc: musicBloc,
                                        musicListCtx: context,
                                        showAddToQueue: true,
                                        isFav: widget.musicData[index].favourite!,
                                        onAddToQueueTap: () {},
                                        onShareTap: () async {
                                          if (!_isSharing) {
                                            setState(() {
                                              _isSharing = true;
                                            });
                                            await Share.share(appLocalizations
                                                .songShareTemplates);
                                            setState(() {
                                              _isSharing = false;
                                            });
                                          }
                                        },
                                        onAddToPlayListTap: () {
                                          context.push(
                                            Routes.createPlayList,
                                            extra: PlayListArgs(
                                              songId: music.id ?? 0,
                                            ),
                                          );
                                        },
                                        onRemoveFromPlayListTap: () {
                                          musicBloc.add(RemoveSongFromPlayList(
                                              playListId: widget.playListId!,
                                              songId: music.id!));
                                        },
                                        addToPlaylist: widget.addToPlaylist,
                                      );
                                      if (value != null) {
                                        setState(() {
                                          widget.musicData[index].favourite =
                                              value;
                                        });
                                      }
                                    },
                              child: SizedBox(
                                height: 60,
                                width: 40,
                                child: CustomSvgIcons(
                                    touchableWidth: 80.w,
                                    touchableHeight: 80.h,
                                    icon: SvgIcons.menuThreeDot),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ) ;
                },
              ),
            ):SizedBox(),
          ],
        ),
      ),
    );
  }
}
// return BlocProvider.value(
//   value: musicBloc,
//   child: Column(
//     children: [
//
//       Text("data"),
//
//       Center(
//         child: ListView.builder(
//           shrinkWrap: true,
//           // physics: const NeverScrollableScrollPhysics(),
//           itemCount: widget.musicData.length,
//           itemBuilder: (context, index) {
//             final music = widget.musicData[index];
//             // bool isFav = isFavList[index];
//             return GestureDetector(
//               onTap: () {
//                 context.push(
//                   Routes.songPlayerScreen,
//                   extra: SongPLayerArguments(
//                     index: index,
//                     songs: widget.musicData,
//                   ),
//                 );
//               },
//               child: Container(
//                 width: 343,
//                 height: 67,
//                 padding: const EdgeInsets.all(8.0),
//                 margin: const EdgeInsets.symmetric(vertical: 6.0),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     const SizedBox(width: 10),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//
//                           Text(
//                             music.songName ?? "",
//                             style: const TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           if (widget.showArtistName)
//                             Text(
//                               'Artist: ${music.singerName}',
//                               style: const TextStyle(
//                                 fontSize: 14,
//                                 color: Colors.grey,
//                               ),
//                             ),
//                         ],
//                       ),
//                     ),
//                     BlocListener<MusicBloc, MusicState>(
//                       // listenWhen: (pre, cur) {
//                       //   return (cur is SongLikedState);
//                       // },
//                       listener: (context, state) {
//                         // if (state is SongLikedState) {
//                         //   isFavList[index] = state.data;
//                         //   if (isFavList[index]) {
//                         //     CustomSnackBar(
//                         //             context: context,
//                         //             message: appLocalizations.addedToFavorites)
//                         //         .showSuccess();
//                         //   } else {
//                         //     CustomSnackBar(
//                         //             context: context,
//                         //             message:
//                         //                 appLocalizations.removedFromFavorites)
//                         //         .showSuccess();
//                         //   }
//                         // }
//                       },
//                       child: GestureDetector(
//                         onTap: () async {
//                           final value = await showOptions(
//                             songId: music.id,
//                             musicBloc: musicBloc,
//                             musicListCtx: context,
//                             showAddToQueue: true,
//                             isFav: widget.musicData[index].favourite,
//                             onAddToQueueTap: () {},
//                             onShareTap: () async {
//                               if (!_isSharing) {
//                                 setState(() {
//                                   _isSharing = true;
//                                 });
//                                 await Share.share(
//                                     appLocalizations.songShareTemplates);
//                                 setState(() {
//                                   _isSharing = false;
//                                 });
//                               }
//                             },
//                             onAddToPlayListTap: () {
//                               context.push(
//                                 Routes.createPlayList,
//                                 extra: PlayListArgs(
//                                   songId: music.id ?? 0,
//                                 ),
//                               );
//                             },
//                             onRemoveFromPlayListTap: () {
//                               musicBloc.add(RemoveSongFromPlayList(
//                                   playListId: widget.playListId!,
//                                   songId: music.id));
//                             },
//                             addToPlaylist: widget.addToPlaylist,
//                           );
//
//                           if (value != null) {
//                             setState(() {
//                               widget.musicData[index].favourite = value;
//                             });
//                           }
//                           print("...22.........$isFavList");
//                         },
//                         child: SizedBox(
//                           height: 60,
//                           width: 40,
//                           child: Padding(
//                             padding: const EdgeInsets.only(left: 10),
//                             child: CustomSvgIcons(
//                                 touchableWidth: 80.w,
//                                 touchableHeight: 80.h,
//                                 icon: SvgIcons.menuThreeDot),
//                           ),
//                         ),
//                       ),
//                     )
//                   ],
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     ],
//   ),
// );
