import 'package:daiv/common_import.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/music_list_args.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/widgets/music_list.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';

class MusicListScreen extends StatefulWidget {
  final MusicListArgs args;

  const MusicListScreen({super.key, required this.args});

  @override
  State<MusicListScreen> createState() => _MusicListScreenState();
}

class _MusicListScreenState extends State<MusicListScreen> {
  final Map<String, List<Map<String, String>>> musicData = {
    "Katha": [
      {
        "title": "Shiva Parvati Song",
        "artist": "Ashwika Singh",
        "image": "assets/png/mahadev_1.png"
      },
      {
        "title": "Shiva Parvati Song",
        "artist": "Ashwika Singh",
        "image": "assets/png/mahadev_1.png"
      },
    ],
    "Aarti": [
      {
        "title": "Shiva Parvati Song",
        "artist": "Ashwika Singh",
        "image": "assets/png/mahadev_1.png"
      },
      {
        "title": "Shiva Parvati Song",
        "artist": "Ashwika Singh",
        "image": "assets/png/mahadev_1.png"
      },
    ],
    "Bhajan": [
      {
        "title": "Shiva Parvati Song",
        "artist": "Ashwika Singh",
        "image": "assets/png/mahadev_1.png"
      },
      {
        "title": "Shiva Parvati Song",
        "artist": "Ashwika Singh",
        "image": "assets/png/mahadev_1.png"
      },
    ],
    "Chalisa": [
      {
        "title": "Shiva Parvati Song",
        "artist": "Ashwika Singh",
        "image": "assets/png/mahadev_1.png"
      },
      {
        "title": "Shiva Parvati Song",
        "artist": "Ashwika Singh",
        "image": "assets/png/mahadev_1.png"
      },
    ],
  };

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: CustomAppBar(
        title: widget.args.appBarName,
        backGroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemBuilder: (context, index) => MusicList(
          categoryName: "",
          musicData: musicData["Katha"]!,
        ),
      ),
    );
  }
}
