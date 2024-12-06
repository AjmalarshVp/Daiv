import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_card_gradients.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';

class CardGradientBorder extends StatelessWidget {
  const CardGradientBorder(
      {super.key,
      required this.widgets,
      required this.onPressed,
      required this.height,
      this.width,
      this.padding});
  final Widget widgets;
  final VoidCallback onPressed;
  final double height;
  final double? width;
  final EdgeInsets? padding;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: onPressed,
      child: DecoratedBox(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 0,
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
          gradient: theme.extension<CustomCardTheme>()!.gameCardGradient,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Container(
          margin: const EdgeInsets.all(1),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Container(
            height: height,
            width: width ?? MediaQuery.sizeOf(context).width,
            padding: padding ?? EdgeInsets.symmetric(horizontal: 15.w),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: RadialGradient(
                colors: [
                  const Color(0xffF3F1EB).withOpacity(0.100),
                  const Color(0xff67687C).withOpacity(0.100),
                ],
                stops: const [0, 100],
              ),
            ),
            child: widgets,
          ),
        ),
      ),
    );
  }
}
