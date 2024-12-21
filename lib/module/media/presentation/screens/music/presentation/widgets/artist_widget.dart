import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/artist_seemore_screen_args.dart';
import 'package:daiv/module/seva/presentation/widgets/seva_category_widget.dart';
import 'package:daiv/module/temple/model/arti_model.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../../../../utils/constants/routes_name.dart';
import '../../data/artist_model.dart';

class ArtistWidget extends StatefulWidget {
  final List<Content> artistList;

  const ArtistWidget({Key? key, required this.artistList}) : super(key: key);

  @override
  State<ArtistWidget> createState() => _ArtistWidgetState();
}

class _ArtistWidgetState extends State<ArtistWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () {},
            child: CommonSeeMoreListTile(
              txt: "Popular Artists",
              isSeeMore: true,
              onTap: () {
                context.push(Routes.artistSeeMoreScreen,
                    extra: ArtistSeeMoreArgs(artist: widget.artistList));
              },
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 140,
            // Set a fixed height for the ListView to prevent overflow
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: widget.artistList.length,
              itemBuilder: (context, index) {
                return _buildArtistContainer(widget.artistList[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildArtistContainer(Content artist) {
    return Container(
      margin: const EdgeInsets.only(right: 12.0),
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        // color: Colors.red,
        borderRadius: BorderRadius.circular(8),
        image: DecorationImage(
          image: NetworkImage(artist.singerImage?.filePath ?? ""),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            bottom: 8,
            left: 8,
            child: Text(
              artist.singerName ?? "fff",
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 11,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
