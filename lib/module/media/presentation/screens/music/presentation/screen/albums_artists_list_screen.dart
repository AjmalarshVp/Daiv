import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/media/presentation/screens/music/data/album_model.dart'
as album;
import 'package:daiv/module/media/presentation/screens/music/data/artist_model.dart' as artist;
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../arguments/music_list_args.dart';

class AlbumsArtistListArgs {
  final album.AlbumModel? albums;
  final artist.ArtistModel? artists;
  final String title;
  final bool isAlbum;

  AlbumsArtistListArgs(this.albums, this.artists, this.title, this.isAlbum);
}

class AlbumsArtistsListScreen extends StatefulWidget {
  const AlbumsArtistsListScreen({super.key, required this.args});

  final AlbumsArtistListArgs args;

  @override
  State<AlbumsArtistsListScreen> createState() =>
      _AlbumsArtistsListScreenState();
}

class _AlbumsArtistsListScreenState extends State<AlbumsArtistsListScreen> {

  @override
  Widget build(BuildContext context) {
    final albums = widget.args.albums;
    final artists = widget.args.artists;
    final isAlbum = widget.args.isAlbum;
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final hasContent = isAlbum
        ? (albums != null && albums.content.isNotEmpty)
        : (artists != null && artists.content.isNotEmpty);

    return CustomScaffold(
      appBar: CustomAppBar(
          title: widget.args.title,
          titleStyle: style.bold16?.copyWith(
          fontFamily: "CabinetGrotesk",
          fontWeight: FontWeight.w500,
        ),
          notificationIcon: true,
          favIcon: true,
      ),
      body: hasContent
          ? Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            20.hGap,
            SafeArea(
              child: SizedBox(
                height: 140,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: isAlbum
                      ? albums!.content.length
                      : artists!.content.length,
                  itemBuilder: (context, index) {
                    return isAlbum
                        ? _buildAlbumContainer(albums!.content[index])
                        : _buildArtistContainer(artists!.content[index]);
                  },
                ),
              ),
            ),
          ],
        ),
      )
          : const Center(child: Text("No data available")),
    );
  }

  // Common reusable UI widget
  Widget buildCommonItem({
    required String imageUrl,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 12.0),
        width: 140.w,
        height: 120.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.grey.shade100,
          image: DecorationImage(
            image: NetworkImage(imageUrl),
            fit: BoxFit.cover,
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              bottom: 8,
              left: 8,
              right: 8,
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  // shadows: [Shadow(color: Colors.black, blurRadius: 2)],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Album card
  Widget _buildAlbumContainer(album.Content albumData) {
    return buildCommonItem(
      imageUrl: albumData.albumImage?.filePath ?? '',
      label: albumData.albumName ?? '',
      onTap: () {
        context.push(
          Routes.musicListPage,
          extra: MusicListArgs(
            appBarName: albumData.albumName ?? '',
            songs: albumData.songResponseList,
          ),
        );
      },
    );
  }

  // Artist card
  Widget _buildArtistContainer(artist.Content artistData) {
    return buildCommonItem(
      imageUrl: artistData.singerImage?.filePath ?? '',
      label: artistData.singerName ?? '',
      onTap: () {
        context.push(
          Routes.musicListPage,
          extra: MusicListArgs(
              appBarName:
              artistData.singerName ?? '',
              songs:artistData.songResponseList ?? [],
              showArtistName: false),
        );
      },
    );
  }
}
