import 'package:daiv/module/account_settings/presentation/screens/account_settings_screen.dart';
import 'package:daiv/module/media/presentation/screens/music/data/getPlayList_model.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/music_list_args.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/play_list_args.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../arguments/play_songs_list.dart';

class PlayListWidget extends StatefulWidget {
  final List<PlayListData> playlist;

  const PlayListWidget({super.key, required this.playlist});

  @override
  State<PlayListWidget> createState() => _PlayListWidgetState();
}

class _PlayListWidgetState extends State<PlayListWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () {
              context.push(Routes.createPlayList, extra: PlayListArgs());
            },
            child: Container(
                margin: const EdgeInsets.only(right: 12.0),
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF000000).withOpacity(0.14),
                        blurRadius: 3,
                        spreadRadius: 1,
                        offset: const Offset(0, 5),
                      ),
                    ]),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    10.hGap,
                    const Icon(Icons.add),
                    5.hGap,
                    const Text(
                      "CreatePlayList",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    )
                  ],
                )),
          ),
          Expanded(
            child: SizedBox(
              height: 110,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: widget.playlist.length,
                itemBuilder: (context, index) {
                  return _buildAratiContainer(widget.playlist[index], index);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAratiContainer(PlayListData arati, int index) {
    return GestureDetector(
      onTap: () {
        context.push(Routes.playListSongs,
            extra: PlaySongsListArgs(
                id: arati.id ?? 0,
                appBar: arati.playlistName ?? "0",
                songResponseList: arati.songs ?? []));
      },
      child: Container(
        margin: const EdgeInsets.only(right: 12.0),
        width: 110,
        height: 100,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF000000).withOpacity(0.14),
              blurRadius: 3,
              spreadRadius: 1,
              offset: const Offset(0, 5),
            ),
          ],
          image:
              // arati.songs!.isNotEmpty &&
              //         arati.songs![index].songImage!.filePath!.isNotEmpty
              //     ? DecorationImage(
              //         image: NetworkImage(
              //             arati.songs?[index].songImage?.filePath ?? ""),
              //         fit: BoxFit.cover,
              //       )
              //     :
              DecorationImage(
            image: AssetImage(AssetsPath.musicicon),
            fit: BoxFit.cover,
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              bottom: 8,
              left: 8,
              child: Text(
                arati.playlistName ?? "",
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
