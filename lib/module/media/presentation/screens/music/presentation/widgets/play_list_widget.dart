import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/media/presentation/screens/music/data/getPlayList_model.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/play_list_args.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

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
    final appLocalizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Create Your Playlist Button
        GestureDetector(
          onTap: () {
            context.push(Routes.createPlayList, extra: PlayListArgs());
          },
          child: Container(
            width: 343.w,
            height:65.h,
            // padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(width:2,color: Colors.grey.shade300),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  const Icon(Icons.add, color: Color(0xFF67687C)),
                  SizedBox(width: 12.w),
                  Text(
                    appLocalizations.createPlayList,
                    style:  style.bold18?.copyWith(
                      fontFamily: "CabinetGrotesk",
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        SizedBox(height: 20.h),
        // Section Label
        const Text(
          "My Playlists",
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        15.hGap,
        // Playlist Items
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: widget.playlist.length,
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            return _buildPlaylistRow(widget.playlist[index]);
          },
        ),
      ],
    );
  }

  Widget _buildPlaylistRow(PlayListData playlist) {
    return GestureDetector(
      onTap: () {
        context.push(
          Routes.playListSongs,
          extra: PlaySongsListArgs(
            id: playlist.id ?? 0,
            appBar: playlist.playlistName ?? "0",
            songResponseList: playlist.songs ?? [],
          ),
        );
      },
      child: Container(
        width: 343.h,
        height:67.w,
        padding: EdgeInsets.symmetric(horizontal: 8.0.w, vertical: 8.0.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(width:1,color: Colors.grey.shade300),
          // boxShadow: [
          //   BoxShadow(
          //     color: Colors.grey.withOpacity(0.3),
          //     spreadRadius: 4,
          //     blurRadius: 2,
          //     offset: const Offset(0, 4),
          //   ),
          // ],
        ),
        child: Row(
          // mainAxisAlignment:MainAxisAlignment.spaceBetween,
          children: [
            // Playlist Name
            Container(
              height: 51.h,
              width: 51.w,
              decoration:  BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: DecorationImage(
                      image: NetworkImage(
                          playlist.songs![0].songImage?.filePath ??   "https://www.savisingingactor.com/wp-content/uploads/2014/08/musicnotes-thumb-400x400-335656.jpg"),
                      fit: BoxFit
                          .fill)
              ),
            ),
            8.wGap,
            Text(
              playlist.playlistName ?? "Untitled Playlist",
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 15,
              ),
            ),
            const Spacer(),
            // More Options
            const Icon(
                Icons.more_vert,
                color:Color(0xFF67687C),
            ),
          ],
        ),
      ),
    );
  }
}

