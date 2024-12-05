import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:go_router/go_router.dart';

class VideoCategory extends StatelessWidget {
  const VideoCategory(
      {super.key, required this.categoryName, this.showMore = false});
  final String categoryName;
  final bool showMore;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return Padding(
      padding: EdgeInsets.only(left: 15.w),
      child: Column(
        children: [
          Row(
            children: [
              CustomSvgIcons(
                icon: SvgIcons.categoryIcon,
              ),
              TextWidget(
                textContent: categoryName,
                tStyle: style.bold16!.copyWith(
                  color: Colors.black,
                ),
              ),
              const Spacer(),
              if (showMore)
                GestureDetector(
                  onTap: () =>
                      context.push(Routes.categoryVideo, extra: categoryName),
                  child: TextWidget(
                    textContent: 'Show More',
                    tStyle: style.medium14!.copyWith(
                      color: const Color(0xff8C5E26),
                      decoration: TextDecoration.underline,
                      decorationColor: const Color(0xff8C5E26),
                    ),
                  ),
                ),
              15.wGap,
            ],
          ),
          12.hGap,
          SizedBox(
            height: 168.h,
            width: MediaQuery.sizeOf(context).width,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: 4,
              itemBuilder: (_, index) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 120.h,
                      width: 193.w,
                      padding: EdgeInsets.only(
                        top: 82.h,
                        left: 127.w,
                        bottom: 12.h,
                        right: 12.w,
                      ),
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(
                            AssetsPath.domeImg2,
                          ),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: TextWidget(
                          textContent: '05:30',
                          tStyle: style.medium14!.copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    12.hGap,
                    SizedBox(
                      width: 193.w,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            height: 36.h,
                            width: 157.w,
                            child: TextWidget(
                              tAlign: TextAlign.left,
                              overFlow: TextOverflow.ellipsis,
                              maxLines: 2,
                              textContent: 'Understanding Rahu and Ketu',
                              tStyle: style.semiBold12!.copyWith(
                                color: Colors.black,
                              ),
                            ),
                          ),
                          CustomSvgIcons(
                            height: 20.h,
                            icon: SvgIcons.menuThreeDot,
                          ),
                          0.wGap,
                        ],
                      ),
                    )
                  ],
                );
              },
              separatorBuilder: (context, i) {
                return 8.wGap;
              },
            ),
          )
        ],
      ),
    );
  }
}
