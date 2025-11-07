import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

class GradientBorderContainer extends StatelessWidget {
  final Widget child;
  final double? height;
  final double? width;
  final List<Color>? gradientColors;
  final EdgeInsetsGeometry? padding;
  final double? borderRadius;
  final Color? bgColor;

  const GradientBorderContainer({
    super.key,
    required this.child,
    this.width,
    this.height,
    this.gradientColors,
    this.padding,
    this.borderRadius,
    this.bgColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: GradientBorderPainter(
        colors: gradientColors,
        borderRadius: borderRadius,
      ),
      child: Padding(
        padding: EdgeInsets.all(1.w),
        child: Container(
          alignment: Alignment.center,
          height: height,
          width: width,
          padding: padding ??
              EdgeInsets.all(
                12.w,
              ),
          decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(borderRadius ?? 12)),
          child: child,
        ),
      ),
    );
  }
}

class GradientBorderPainter extends CustomPainter {
  final List<Color>? colors;
  final double? borderRadius;

  GradientBorderPainter({this.colors, this.borderRadius});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..shader = LinearGradient(
        colors: colors ?? [Colors.white, const Color(0x1E1E1E)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final Rect rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final RRect rrect =
        RRect.fromRectAndRadius(rect, Radius.circular(borderRadius ?? 12));

    // Draw the rounded rectangle with gradient border
    canvas.drawRRect(rrect, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
