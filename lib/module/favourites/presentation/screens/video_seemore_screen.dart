import 'package:daiv/utils/common_widgets/custom_app_bar.dart';

import '../../../../common_import.dart';
import '../../data/video_model.dart';
import '../widgets/video_showmore_widget.dart';

class VideoSeemoreScreen extends StatefulWidget {
  const VideoSeemoreScreen({super.key});

  @override
  State<VideoSeemoreScreen> createState() => _VideoSeemoreScreenState();
}

class _VideoSeemoreScreenState extends State<VideoSeemoreScreen> {

  final List<VideoItem> videoItems = [
    VideoItem(
      title: "05:30",
      imageUrl: "assets/png/video1.png",
      videoName: 'Understanding Rahu and Ketu',
    ),
    VideoItem(
      title: "05:30",
      imageUrl: "assets/png/video1.png",
      videoName: 'Understanding Rahu and Ketu',
    ),
    VideoItem(
      title: "05:30",
      imageUrl: "assets/png/video1.png",
      videoName: 'Understanding Rahu and Ketu',
    ),
    VideoItem(
      title: "05:30",
      imageUrl: "assets/png/video1.png",
      videoName: 'Understanding Rahu and Ketu',
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(title: 'Videos'),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                VideoShowmoreWidget(videoItems: videoItems,)              ],
            ),

          )
        ],
      ),
    );
  }
}
