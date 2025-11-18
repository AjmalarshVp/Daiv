import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/music_list_args.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/screen/albums_artists_list_screen.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../../../seva/presentation/widgets/seva_category_widget.dart';
import '../../data/album_model.dart' as album;
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../data/artist_model.dart' as artist;


class PopularAlbumsWidget extends StatefulWidget {
  final album.AlbumModel albums;
  final artist.ArtistModel artists;

  const PopularAlbumsWidget({super.key, required this.albums,required this.artists});

  @override
  State<PopularAlbumsWidget> createState() => _PopularAlbumsWidgetState();
}

class _PopularAlbumsWidgetState extends State<PopularAlbumsWidget> {
  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonSeeMoreListTile(
            txt: appLocalizations.popularAlbums,
            isSeeMore: true,
            onTap: () {
              context.push(Routes.albumsArtistsListScreen,
                  extra: AlbumsArtistListArgs(
                      widget.albums, null, appLocalizations.popularAlbums, true));
            },
            seeMoreText: appLocalizations.seeMore,
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 120,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: widget.albums.content.length,
              itemBuilder: (context, index) {
                return _buildAlbumContainer(widget.albums.content[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAlbumContainer(album.Content album) {
    return GestureDetector(
      onTap: () {
        context.push(
          Routes.musicListPage,
          extra: MusicListArgs(
            appBarName: album.albumName ?? '',
            songs: album.songResponseList,
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(right: 12.0),
        width: 120,
        height: 120,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.grey.shade100,
          image: DecorationImage(
            image: NetworkImage(Uri.encodeFull(album.albumImage?.filePath ?? "")),
            fit: BoxFit.cover,
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              bottom: 8,
              left: 8,
              child: Text(
                album.albumName ?? '',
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
  }
}
