import 'package:daiv/utils/common_widgets/custom_app_bar.dart';

import '../../../../common_import.dart';
import '../../data/music_model.dart';
import '../widgets/music_showmore_widget.dart';

class MusicSeemoreScreen extends StatefulWidget {
  const MusicSeemoreScreen({super.key});

  @override
  State<MusicSeemoreScreen> createState() => _MusicSeemoreScreenState();
}

class _MusicSeemoreScreenState extends State<MusicSeemoreScreen> {

  final List<MusicItem> musicItem = [
    MusicItem(
      title: "Shiva Parvathi Chalisa",
      artistName: "Ashwika Singh",
      imageUrl: "assets/png/shiva.png",
    ),
    MusicItem(
      title: "Shiva Parvathi Chalisa",
      artistName: "Ashwika Singh",
      imageUrl: "assets/png/shiva.png",
    ),
    MusicItem(
      title: "Shiva Parvathi Chalisa",
      artistName: "Ashwika Singh",
      imageUrl: "assets/png/shiva.png",
    ),

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(title: 'Music'),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                MusicShowmoreWidget(musicItems: musicItem),

              ],
            ),

          )
        ],
      ),
    );
  }
}
