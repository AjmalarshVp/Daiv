import 'package:daiv/common_import.dart';
import 'package:daiv/module/favourites/data/music_model.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/song_player_argumets.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:go_router/go_router.dart';

class MusicSeeMoreScreen extends StatefulWidget {
  const MusicSeeMoreScreen({super.key, required this.musicItems});
  final List<MusicContent> musicItems;

  @override
  State<MusicSeeMoreScreen> createState() => _MusicSeeMoreScreenState();
}

class _MusicSeeMoreScreenState extends State<MusicSeeMoreScreen> {
  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: CustomAppBar(title: 'Music'),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            children: [
              ListView.builder(
                shrinkWrap: true,
                itemCount: widget.musicItems.length,
                itemBuilder: (context, index) {
                  final musicItem = widget.musicItems[index];
                  return GestureDetector(
                    onTap: () {
                      context.push(
                        Routes.songPlayerScreen,
                        extra: SongPLayerArguments(
                          index: index,
                          songs: widget.musicItems,
                        ),
                      );
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      child: Row(
                        children: [
                          Container(
                            width: 51,
                            height: 51,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              image: DecorationImage(
                                image:
                                    NetworkImage(musicItem.songImage.filePath),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  musicItem.songName,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: 'Text/font family/body',
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  musicItem.singerName,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xFF4C4C4C),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          CustomSvgIcons(
                            icon: SvgIcons.favoriteheart,
                            width: 16,
                            height: 15,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
