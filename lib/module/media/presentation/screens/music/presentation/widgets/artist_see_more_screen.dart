import 'package:daiv/common_import.dart';
import 'package:daiv/module/media/presentation/screens/music/data/artist_model.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/artist_seemore_screen_args.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';

class ArtistSeeMoreScreen extends StatefulWidget {
  final ArtistSeeMoreArgs args;

  const ArtistSeeMoreScreen({super.key, required this.args});

  @override
  State<ArtistSeeMoreScreen> createState() => _ArtistSeeMoreScreenState();
}

class _ArtistSeeMoreScreenState extends State<ArtistSeeMoreScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: CustomAppBar(title: "Album"),
        body: Padding(
          padding: const EdgeInsets.all(0.0),
          child: GridView.builder(
              itemCount: widget.args.artist.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3),
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: _buildArtistContainer(widget.args.artist[index]),
                );
              }),
        ));
  }
  Widget _buildArtistContainer(Content artist) {
    return Container(
      margin: const EdgeInsets.only(right: 0),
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
              artist.singerName ?? "",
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
