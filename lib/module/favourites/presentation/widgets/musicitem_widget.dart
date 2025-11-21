import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/song_player_argumets.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/constants/routes_name.dart';
import '../../data/music_model.dart';

class MusicItemWidget extends StatelessWidget {
  final List<MusicContent> musicItems;
  final VoidCallback onBack;
  final Function(int id) onUnLike;

  const MusicItemWidget(
      {super.key,
      required this.musicItems,
      required this.onBack,
      required this.onUnLike});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              appLocalization.music,
              style: style.bold16!,
            ),
            GestureDetector(
              onTap: () {
                context
                    .push(
                      Routes.musicShowMore,
                      extra: musicItems,
                    )
                    .whenComplete(
                      () => onBack.call(),
                    );
              },
              child: Container(
                padding: const EdgeInsets.all(4.0),
                child: Text(
                  style: style.medium14!.copyWith(
                    color: const Color(0xFF8C5E26),
                    decoration: TextDecoration.underline,
                    decorationColor: const Color(0xFF8C5E26),
                  ),
                  appLocalization.showMore,
                ),
              ),
            ),
          ],
        ),
        16.hGap,
        ListView.builder(
          shrinkWrap: true,
          itemCount: musicItems.length,
          itemBuilder: (context, index) {
            final musicItem = musicItems[index];
            return GestureDetector(
              onTap: () {
                context
                    .push(
                      Routes.songPlayerScreen,
                      extra: SongPLayerArguments(
                        index: index,
                        songs: musicItems,
                      ),
                    )
                    .whenComplete(
                      () => onBack.call(),
                    );
              },
              child: Padding(
                padding: EdgeInsets.only(bottom: 8.h),
                child: Row(
                  children: [
                    Container(
                      width: 51,
                      height: 51,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        image: DecorationImage(
                          image: NetworkImage(musicItem.songImage.filePath),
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
                      onTap: () => onUnLike(musicItem.id),
                      icon: SvgIcons.favoriteheart,
                      width: 16,
                      height: 15,
                    ),
                    15.wGap,
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
