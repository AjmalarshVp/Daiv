import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_card_gradients.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';

class CommunitySearchCard extends StatelessWidget {
  const CommunitySearchCard({super.key});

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
              textContent: 'Community Channel',
              tStyle: style.bold16!,
            ),
            TextWidget(
              textContent: 'See More',
              tStyle: style.medium14!.copyWith(
                color: const Color(0xff8C5E26),
                decoration: TextDecoration.underline,
                decorationColor: const Color(0xff8C5E26),
              ),
            ),
          ],
        ),
        12.hGap,
        SizedBox(
          height: 185.h,
          child: ListView.separated(
            separatorBuilder: (_, i) {
              return 10.hGap;
            },
            itemCount: 3,
            itemBuilder: (context, index) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    height: 48.h,
                    width: 48.w,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: AssetImage(
                          AssetsPath.domeImg2,
                        ),
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                  15.wGap,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextWidget(
                        textContent: 'Lorem Ipsum',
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
                  const Spacer(),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      gradient: theme
                          .extension<CustomCardTheme>()!
                          .outLineBorderGradient,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(1.0),
                      child: CommonElevatedButton(
                        width: 56.w,
                        height: 32.h,
                        bgColor: Colors.white,
                        label: 'Join',
                        labelTStyle:
                            style.medium12!.copyWith(color: Colors.black),
                      ),
                    ),
                  )
                ],
              );
            },
          ),
        )
      ],
    );
  }
}
