import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/global_search/data/search_music_model.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/song_player_argumets.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:go_router/go_router.dart';

class MusicCard extends StatelessWidget {
  final List<SearchMusicModel> musicModel;

  const MusicCard({
    super.key,
    required this.musicModel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextWidget(
              textContent: 'Music',
              tStyle: style.bold16!,
            ),
          ],
        ),
        12.hGap,
        SizedBox(
          height: 185.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: musicModel.length,
            itemBuilder: (context, index) {
              final music = musicModel[index];
              return GestureDetector(
                onTap: () {
                  context.push(
                    Routes.songPlayerScreen,
                    extra: SongPLayerArguments(
                      index: index,
                      songs: musicModel,
                    ),
                  );
                },
                child: Padding(
                  padding: EdgeInsets.only(right: 7.w),
                  child: SizedBox(
                    width: 118.w,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 140.h,
                          width: 118.w,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            image: DecorationImage(
                              image: NetworkImage(
                                music.songImage?.filePath ?? '',
                              ),
                              fit: BoxFit.fill,
                            ),
                          ),
                        ),
                        TextWidget(
                          textContent: music.songName ?? '',
                          maxLines: 1,
                          overFlow: TextOverflow.ellipsis,
                          tStyle: style.bold14!,
                        ),
                        TextWidget(
                          textContent: music.singerName ?? '',
                          maxLines: 1,
                          overFlow: TextOverflow.ellipsis,
                          tStyle: style.regular12!.copyWith(
                            color: const Color(0xff67687C),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        )
      ],
    );
  }
}
