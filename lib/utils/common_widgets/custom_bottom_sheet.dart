import 'package:daiv/common_import.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CustomBottomSheetContent extends StatelessWidget {
  final Widget widget;

  final double? height;
  final double? width;
  final Function()? onPop;
  final EdgeInsetsGeometry? innerPadding;
  final EdgeInsetsGeometry? outerPadding;

  const CustomBottomSheetContent({
    super.key,
    required this.widget,
    this.height,
    this.width,
    this.onPop,
    this.innerPadding,
    this.outerPadding,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final appLocalization = AppLocalizations.of(context)!;



    return Stack(
      alignment: Alignment.topCenter,
      clipBehavior: Clip.none,
      children: <Widget>[
        Container(
          decoration: BoxDecoration(
            color: theme.cardColor,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(10),
            ),
          ),
          height: height,
          width: width ?? MediaQuery.of(context).size.width,
          margin: outerPadding ?? const EdgeInsets.only(top: 30),
          padding: innerPadding ??
              const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
          child: widget,
        ),
      ],
    );
  }
}
