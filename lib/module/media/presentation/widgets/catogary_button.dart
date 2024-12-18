import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_card_gradients.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';

class CategoryButton extends StatelessWidget {
  const CategoryButton(
      {super.key,
      required this.onPressed,
      required this.buttonIcon,
      required this.buttonName,
      required this.isSelected,
      this.networkImage = false,
      required this.size});
  final VoidCallback onPressed;
  final String buttonIcon;
  final String buttonName;
  final bool isSelected;
  final bool networkImage;
  final MainAxisSize size;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    return GestureDetector(
      onTap: onPressed,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          gradient: isSelected
              ? theme.extension<CustomCardTheme>()!.outLineBorderGradient
              : null,
        ),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
          margin: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: const Color(0xffE6E6E6),
          ),
          child: Row(
            mainAxisSize: size,
            children: [
              if (networkImage)
                Image.network(
                  buttonIcon,
                  height: 20.h,
                )
              else
                Image.asset(buttonIcon),
              10.wGap,
              TextWidget(
                textContent: buttonName,
                tStyle: style.medium16!.copyWith(
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
