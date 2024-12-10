import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_bottom_sheet.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_field.dart';
import 'package:daiv/utils/constants/assets_path.dart';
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
                  padding: const EdgeInsets.all(14),
                  child: const Icon(Icons.camera_alt),
                ),
                GestureDetector(
                  onTap: () =>
                      _openBottomSheetForMusic(context, theme, style, size),
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: theme.disabledColor,
                      ),
                      color: const Color(0xFFF3F1EB),
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(24),
                    child: CustomSvgIcons(
                      icon: SvgIcons.musicOutlinedIcon,
                      height: 30,
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: theme.disabledColor,
                    ),
                    shape: BoxShape.circle,
                  ),
                  padding: const EdgeInsets.all(14),
                  child: const Icon(CupertinoIcons.forward),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _openBottomSheetForMusic(
    BuildContext context,
    ThemeData theme,
    TextStyleThemeExtension style,
    Size size,
  ) {
    final searchController = TextEditingController();
    showModalBottomSheet(
      context: context,
      builder: (ctx) => CustomBottomSheetContent(
        height: size.height / 1.8,
        innerPadding: const EdgeInsets.all(8),
        outerPadding: const EdgeInsets.all(8),
        widget: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Choose Aarti Song',
                  style: style.bold14,
                ),
                const Icon(Icons.close),
              ],
            ),
            7.hGap,
            Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade400,
                          blurRadius: 3,
                          spreadRadius: 1,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: TextFormField(
                      controller: searchController,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        hintText: 'Search',
                        hintStyle: style.regular14lightGrey,
                        prefixIcon: Icon(
                          CupertinoIcons.search,
                          color: Colors.grey,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                            color: Colors.transparent,
                          ),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                            color: Colors.transparent,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                            color: Colors.transparent,
                          ),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 4,
                        ),
                      ),
                    ),
                  ),
                )
              ],
            ),
            10.hGap,
            Text('Recent', style: style.bold14),
            5.hGap,
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    AssetsPath.aartiIcon,
                    width: 35,
                    height: 35,
                    fit: BoxFit.cover,
                  ),
                ),
                10.wGap,
                const Text('Om Jai Jagadhish'),
                Spacer(),
                CustomSvgIcons(
                  icon: SvgIcons.playIcon,
                  color: Colors.black,
                ),
              ],
            ),
            5.hGap,
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    AssetsPath.aartiIcon,
                    width: 35,
                    height: 35,
                    fit: BoxFit.cover,
                  ),
                ),
                10.wGap,
                const Text('Om Jai Jagadhish'),
                Spacer(),
                CustomSvgIcons(
                  icon: SvgIcons.playIcon,
                  color: Colors.black,
                ),
              ],
            ),
            5.hGap,
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    AssetsPath.aartiIcon,
                    width: 35,
                    height: 35,
                    fit: BoxFit.cover,
                  ),
                ),
                10.wGap,
                const Text('Om Jai Jagadhish'),
                Spacer(),
                CustomSvgIcons(
                  icon: SvgIcons.playIcon,
                  color: Colors.black,
                ),
              ],
            ),
            15.hGap,
            Text('Trending',style: style.bold14),
            5.hGap,
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    AssetsPath.aartiIcon,
                    width: 35,
                    height: 35,
                    fit: BoxFit.cover,
                  ),
                ),
                10.wGap,
                const Text('Om Jai Jagadhish'),
                Spacer(),
                CustomSvgIcons(
                  icon: SvgIcons.playIcon,
                  color: Colors.black,
                ),
              ],
            ),
            5.hGap,
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    AssetsPath.aartiIcon,
                    width: 35,
                    height: 35,
                    fit: BoxFit.cover,
                  ),
                ),
                10.wGap,
                const Text('Om Jai Jagadhish'),
                Spacer(),
                CustomSvgIcons(
                  icon: SvgIcons.playIcon,
                  color: Colors.black,
                ),
              ],
            ),
            5.hGap,
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    AssetsPath.aartiIcon,
                    width: 35,
                    height: 35,
                    fit: BoxFit.cover,
                  ),
                ),
                10.wGap,
                const Text('Om Jai Jagadhish'),
                Spacer(),
                CustomSvgIcons(
                  icon: SvgIcons.playIcon,
                  color: Colors.black,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
