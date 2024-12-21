import 'package:daiv/module/media/presentation/screens/music/data/album_model.dart';
import 'package:daiv/module/media/presentation/screens/music/data/song_model.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/album_seemore_screen_args.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/music_list_args.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../../../seva/presentation/widgets/seva_category_widget.dart';

class PopularAratiWidget extends StatefulWidget {
  final List<AlbumData> aratiList;

  const PopularAratiWidget({Key? key, required this.aratiList})
      : super(key: key);

  @override
  State<PopularAratiWidget> createState() => _PopularAratiWidgetState();
}

class _PopularAratiWidgetState extends State<PopularAratiWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () {
              context.push(Routes.musicListPage,
                  extra: MusicListArgs(appBarName: "Popular Album", songs: []));
            },
            child: CommonSeeMoreListTile(
              txt: "Popular Album",
              isSeeMore: true,
              onTap: () {
                context.push(Routes.albumSeeMoreScreen,
                    extra: AlbumSeeMoreArgs(albumData: widget.aratiList));
              },
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 120,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: widget.aratiList.length,
              itemBuilder: (context, index) {
                return _buildAratiContainer(widget.aratiList[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAratiContainer(AlbumData arati) {
    return Container(
      margin: const EdgeInsets.only(right: 12.0),
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        image: DecorationImage(
          image: NetworkImage(arati.albumImage?.filePath ?? ""),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            bottom: 8,
            left: 8,
            child: Text(
              arati.albumName ?? '',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
