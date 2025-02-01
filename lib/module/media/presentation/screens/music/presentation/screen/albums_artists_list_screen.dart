import 'package:daiv/module/media/presentation/screens/music/data/album_model.dart';
import 'package:daiv/module/media/presentation/screens/music/data/artist_model.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../arguments/music_list_args.dart';

class AlbumsArtistListArgs {
  final AlbumModel? albums;
  final ArtistModel? artists;
  final String title;
  final bool isAlbum;

  AlbumsArtistListArgs(this.albums, this.artists, this.title, this.isAlbum);
}

class AlbumsArtistsListScreen extends StatelessWidget {
  const AlbumsArtistsListScreen({super.key, required this.args});

  final AlbumsArtistListArgs args;

  @override
  Widget build(BuildContext context) {

    return CustomScaffold(
      appBar: CustomAppBar(title: args.title),
      body: ListView.builder(
        itemCount: args.isAlbum
            ? args.albums?.content.length
            : args.artists?.content.length,
        itemBuilder: (ctx, idx) {
          if (args.isAlbum) {
            return GestureDetector(
              onTap: () {
                context.push(
                  Routes.musicListPage,
                  extra: MusicListArgs(
                    appBarName: args.albums?.content[idx].albumName ?? '',
                    songs: args.albums?.content[idx].songResponseList ?? [],
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            args.albums?.content[idx].albumImage?.filePath ??
                                '',
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                          ),
                        ),
                        5.wGap,
                        Text(
                          args.albums?.content[idx].albumName ?? '',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          } else {
            return GestureDetector(
              onTap: () {
                context.push(
                  Routes.musicListPage,
                  extra: MusicListArgs(
                      appBarName: args.artists?.content[idx].singerName ?? '',
                      songs: args.artists?.content[idx].songResponseList ?? [],
                      showArtistName: false),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              args.artists?.content[idx].singerImage
                                      ?.filePath ??
                                  '',
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                            )),
                        5.wGap,
                        Text(
                          args.artists?.content[idx].singerName ?? '',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }
        },
      ),
    );
  }
}
