import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:video_player/video_player.dart';

class EditReelScreen extends StatefulWidget {
  const EditReelScreen({
    super.key,
    required this.videoPlayerController,
  });
  final VideoPlayerController videoPlayerController;

  @override
  State<EditReelScreen> createState() => _EditReelScreenState();
}

class _EditReelScreenState extends State<EditReelScreen> {

  @override
  void initState() {
    super.initState();
    widget.videoPlayerController.play();
    widget.videoPlayerController.setLooping(true);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);
    return CustomScaffold(
      appBar: CustomAppBar(
        backGroundColor: Colors.white,
        title: '',
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            Expanded(
              child: Container(
                width: double.maxFinite,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: Colors.redAccent,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: FittedBox(
                    fit: BoxFit.fill,
                    child: SizedBox(
                      width: 1,
                      height: 1,
                      child: VideoPlayer(
                        widget.videoPlayerController,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            20.hGap,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: theme.disabledColor,
                    ),
                    shape: BoxShape.circle,
                  ),
                  padding: EdgeInsets.all(14),
                  child: Icon(Icons.camera_alt),
                ),
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: theme.disabledColor,
                    ),
                    color: const Color(0xFFF3F1EB),
                    shape: BoxShape.circle,
                  ),
                  padding: EdgeInsets.all(14),
                  child: Icon(Icons.music_note_outlined,size: 50,),
                ),
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: theme.disabledColor,
                    ),
                    shape: BoxShape.circle,
                  ),
                  padding: EdgeInsets.all(14),
                  child: Icon(CupertinoIcons.forward),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
