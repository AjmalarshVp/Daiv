import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_card_gradients.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';

class IssuesCard extends StatelessWidget {
  const IssuesCard(
      {super.key,
      required this.cardName,
      required this.isSuccess,
      required this.showSuccess});
  final String cardName;
  final bool isSuccess;
  final bool showSuccess;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient:
            theme.extension<CustomCardTheme>()!.outLineDisableBorderGradient,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Container(
        height: 121.h,
        width: MediaQuery.sizeOf(context).width,
        margin: const EdgeInsets.all(1),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.white,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextWidget(
                    maxLines: 1,
                    overFlow: TextOverflow.ellipsis,
                    textContent: 'Seva',
                    tStyle: style.bold18!.copyWith(
                      color: Colors.black,
                    ),
                  ),
                  TextWidget(
                    maxLines: 1,
                    overFlow: TextOverflow.ellipsis,
                    textContent: 'Nagraha Temple',
                    tStyle: style.medium13!.copyWith(
                      color: const Color(0xff67687C),
                    ),
                  ),
                  TextWidget(
                    maxLines: 1,
                    overFlow: TextOverflow.ellipsis,
                    textContent: 'End of adversities & diseases',
                    tStyle: style.medium11!.copyWith(
                      color: const Color(0xff8D8E9F),
                    ),
                  ),
                  Row(
                    children: [
                      CustomSvgIcons(
                        height: 14.h,
                        icon: SvgIcons.locationIcon,
                        color: const Color(0xffAE6F29),
                      ),
                      5.wGap,
                      TextWidget(
                        maxLines: 1,
                        overFlow: TextOverflow.ellipsis,
                        textContent: 'Varanasi',
                        tStyle: style.semiBold12!.copyWith(
                          color: const Color(0xffAE6F29),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Visibility(
              visible: showSuccess,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 20.h,
                    width: 80.w,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      gradient: isSuccess
                          ? theme
                              .extension<CustomCardTheme>()!
                              .successBoxGradient
                          : theme
                              .extension<CustomCardTheme>()!
                              .cancelBoxGradient,
                    ),
                    child: TextWidget(
                      textContent: isSuccess ? 'Success' : 'Cancelled',
                      tStyle: style.medium12!.copyWith(
                        color: Colors.black,
                      ),
                    ),
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: theme
                          .extension<CustomCardTheme>()!
                          .outLineDisableBorderGradient,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Container(
                      height: 40.h,
                      width: 40.w,
                      margin: const EdgeInsets.all(1),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.white,
                      ),
                      child: CustomSvgIcons(
                        icon: SvgIcons.rightArrowIcon,
                      ),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
