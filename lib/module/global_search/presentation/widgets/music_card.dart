import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/global_search/data/search_music_model.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';

class MusicCard extends StatelessWidget {
  // final List<SearchMusicModel> musicModel;

  const MusicCard({super.key, });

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
            // TextWidget(
            //   textContent: 'See More',
            //   tStyle: style.medium14!.copyWith(
            //     color: const Color(0xff8C5E26),
            //     decoration: TextDecoration.underline,
            //     decorationColor: const Color(0xff8C5E26),
            //   ),
            // ),
          ],
        ),
        12.hGap,
        SizedBox(
          height: 185.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return Padding(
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
                          image: const DecorationImage(
                            image: AssetImage(
                              AssetsPath.music_image,
                            ),
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),
                      TextWidget(
                        textContent:'Lorem ipsum',
                        maxLines: 1,
                        overFlow: TextOverflow.ellipsis,
                        tStyle: style.bold14!,
                      ),
                      TextWidget(
                        textContent: 'Singer name',
                        maxLines: 1,
                        overFlow: TextOverflow.ellipsis,
                        tStyle: style.regular12!.copyWith(
                          color: const Color(0xff67687C),
                        ),
                      ),
                    ],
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
