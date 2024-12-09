import 'package:daiv/common_import.dart';

class GradientSlider extends StatelessWidget {
  final double sliderRadius;
  final Gradient gradient;
  final Color thumbColor;
  final double sliderValue;
  final ValueChanged<double>? onChanged;

  const GradientSlider(
      {Key? key,
      required this.sliderRadius,
      required this.gradient,
      required this.sliderValue,
      this.onChanged,
      required this.thumbColor})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      return IntrinsicHeight(
        child: Stack(
          children: [
            Container(
              width: constraints.maxWidth,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(sliderRadius),
              ),
            ),
            ShaderMask(
              shaderCallback: (bounds) {
                return gradient.createShader(bounds);
              },
              child: Container(
                width: constraints.maxWidth,
                alignment: Alignment.centerLeft,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(sliderRadius),
                  ),
                  width:
                      (constraints.maxWidth - 2 * sliderRadius) * sliderValue +
                          2 * sliderRadius,
                ),
              ),
            ),
            SliderTheme(
                data: SliderThemeData(
                    trackHeight: 20,
                    overlayShape: RoundSliderOverlayShape(overlayRadius: 0),
                    thumbShape: RoundSliderThumbShape(
                      enabledThumbRadius: sliderRadius,
                      elevation: 0,
                      pressedElevation: 0,
                    ),
                    activeTrackColor: Colors.transparent,
                    thumbColor: thumbColor,
                    inactiveTrackColor: Colors.transparent),
                child: Slider(
                  value: sliderValue,
                  onChanged: onChanged,
                )),
          ],
        ),
      );
    });
  }
}

class GradientSliderTrackShape extends SliderTrackShape {
  @override
  void paint(
    PaintingContext context,
    Offset offset, {
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required Animation<double> enableAnimation,
    required Offset thumbCenter,
    Offset? secondaryOffset, // Include this parameter
    bool isEnabled = false,
    bool isDiscrete = false,
    required TextDirection textDirection,
  }) {
    assert(sliderTheme.trackHeight != null);
    final Rect trackRect = getPreferredRect(
      parentBox: parentBox,
      offset: offset,
      sliderTheme: sliderTheme,
      isEnabled: isEnabled,
      isDiscrete: isDiscrete,
    );

    // Define gradient
    const Gradient gradient = LinearGradient(
      colors: [
        Color(0xffAE6F29),
        Color(0xffF2CF66),
        Color(0xffFFEAAE),
        Color(0xffCD9738)
      ], // Gradient colors
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    );

    final Paint activePaint = Paint()
      ..shader = gradient.createShader(Rect.fromLTWH(trackRect.left,
          trackRect.top, thumbCenter.dx - trackRect.left, trackRect.height));
    final Paint inactivePaint = Paint()
      ..color = sliderTheme.inactiveTrackColor!;

    context.canvas.drawRect(
      Rect.fromLTWH(trackRect.left, trackRect.top,
          thumbCenter.dx - trackRect.left, trackRect.height),
      activePaint,
    );

    context.canvas.drawRect(
      Rect.fromLTWH(thumbCenter.dx, trackRect.top,
          trackRect.right - thumbCenter.dx, trackRect.height),
      inactivePaint,
    );
  }

  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    assert(sliderTheme.trackHeight != null);
    final double trackHeight = sliderTheme.trackHeight!;
    final double trackLeft = offset.dx;
    final double trackTop =
        offset.dy + (parentBox.size.height - trackHeight) / 2;
    final double trackWidth = parentBox.size.width;
    return Rect.fromLTWH(trackLeft, trackTop, trackWidth, trackHeight);
  }
}
