import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../../utils/common_widgets/custom_button.dart';

class DivineWidget extends StatefulWidget {
  const DivineWidget({super.key});

  @override
  State<DivineWidget> createState() => _DivineWidgetState();
}

class _DivineWidgetState extends State<DivineWidget> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    final appLocalization = AppLocalizations.of(context)!;
    double getLocalizationsWidth(AppLocalizations appLocalization) {
      String text = appLocalization.unFollow;
      double baseWidth = 150;
      double extraWidth = text.length * 5;
      return baseWidth + extraWidth;
    }
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(10)),
            border: Border.all(
              color: const Color(0xffAE6F29).withOpacity(0.5),
            )

            // GradientBoxBorder(
            //   gradient: LinearGradient(
            //     begin: Alignment.topLeft,
            //     end: Alignment.bottomRight,
            //     colors: [
            //       // Colors.white,
            //       Color(0xffAE6F29),
            //       // Color(0xffAE6F29),
            //       // Colors.white
            //     ],
            //   ),
            //   width: 0.5,
            // ),
            ),
        height: 130,
        child: Stack(
          children: [
            Positioned(
              top: 10,
              right: 0,
              child: Container(
                height: 100,
                width: 200,
                decoration: const BoxDecoration(
                    // color: Colors.red,
                    image: DecorationImage(
                        // colorFilter: ColorFilter.mode(Colors.white, BlendMode.color),
                        image: AssetImage(AssetsPath.divine),
                        fit: BoxFit.contain)),
              ),
            ),
            Positioned(
              top: 45,
              right: 20,
              child: CommonElevatedButton(
                onPressed: () => context.push(Routes.tarotCardScreen),
                shadow: true,
                label: appLocalization.tryNow,
                width: 100,
                height: 42,
                labelTStyle: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Row(
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                            color: const Color(0xffE6E6E6),
                            borderRadius: BorderRadius.circular(8)),
                        height: 30,
                        width: 120,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 5),
                          child: Row(
                            children: [
                              Image.asset(
                                "assets/svg/image 2866-4.png",
                                height: 20,
                                width: 20,
                              ),
                              Text(
                                appLocalization.divineMessage,
                                style: theme
                                    .extension<TextStyleThemeExtension>()
                                    ?.medium12,
                              )
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      SizedBox(
                        // width: MediaQuery.of(context).size.width / 2,

                        width: getLocalizationsWidth(appLocalization),
                        child: Text(
                          '"${appLocalization.tapToUncoverDivineMessage}"',
                          style: theme
                              .extension<TextStyleThemeExtension>()
                              ?.medium18,
                        ),
                      ),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class GradientBoxBorder extends BoxBorder {
  final Gradient gradient;
  final double width;

  const GradientBoxBorder({
    required this.gradient,
    this.width = 1.0,
  });

  @override
  BorderSide get bottom => BorderSide.none;

  @override
  BorderSide get top => BorderSide.none;

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.all(width);

  @override
  bool get isUniform => true;

  @override
  void paint(
    Canvas canvas,
    Rect rect, {
    TextDirection? textDirection,
    BoxShape shape = BoxShape.rectangle,
    BorderRadius? borderRadius,
  }) {
    if (shape == BoxShape.rectangle) {
      if (borderRadius != null) {
        _paintRRect(canvas, rect, borderRadius);
      } else {
        _paintRect(canvas, rect);
      }
    } else {
      _paintCircle(canvas, rect);
    }
  }

  void _paintRect(Canvas canvas, Rect rect) {
    final paint = Paint()
      ..shader = gradient.createShader(rect)
      ..strokeWidth = width
      ..style = PaintingStyle.stroke;
    canvas.drawRect(rect, paint);
  }

  void _paintRRect(Canvas canvas, Rect rect, BorderRadius borderRadius) {
    final paint = Paint()
      ..shader = gradient.createShader(rect)
      ..strokeWidth = width
      ..style = PaintingStyle.stroke;
    final rrect = RRect.fromRectAndCorners(
      rect,
      topLeft: borderRadius.topLeft,
      topRight: borderRadius.topRight,
      bottomLeft: borderRadius.bottomLeft,
      bottomRight: borderRadius.bottomRight,
    );
    canvas.drawRRect(rrect, paint);
  }

  void _paintCircle(Canvas canvas, Rect rect) {
    final paint = Paint()
      ..shader = gradient.createShader(rect)
      ..strokeWidth = width
      ..style = PaintingStyle.stroke;
    canvas.drawCircle(rect.center, rect.shortestSide / 2, paint);
  }

  @override
  ShapeBorder scale(double t) {
    return this;
  }
}
