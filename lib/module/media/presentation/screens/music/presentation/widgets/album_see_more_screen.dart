import 'package:daiv/common_import.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/album_seemore_screen_args.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';

import '../../data/album_model.dart';

class AlbumSeeMoreScreen extends StatefulWidget {
  final AlbumSeeMoreArgs args;

  const AlbumSeeMoreScreen({super.key, required this.args});

  @override
  State<AlbumSeeMoreScreen> createState() => _AlbumSeeMoreScreenState();
}

class _AlbumSeeMoreScreenState extends State<AlbumSeeMoreScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: CustomAppBar(title: "Album"),
        body: Padding(
          padding: const EdgeInsets.all(0.0),
          child: GridView.builder(
              itemCount: widget.args.albumData.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3),
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: _buildAratiContainer(widget.args.albumData[index]),
                );
              }),
        ));
  }

  Widget _buildAratiContainer(AlbumData arati) {
    return Container(
      margin: const EdgeInsets.only(right: 0),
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
