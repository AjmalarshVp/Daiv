import 'package:flutter/material.dart';
class GradientBorderImage extends StatelessWidget {
  final String imagePath;
  final VoidCallback? onTap;

  const GradientBorderImage({
    super.key,
    required this.imagePath,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Widget imageWidget = Image.asset(
      imagePath,
      fit: BoxFit.contain,
    );

    Widget borderedImage = Stack(
      children: [
        imageWidget,
        Positioned(
          top: 0,
          bottom: 0,
          right: 0,
          width: 4, // Thickness of the right border
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFFCD9738), // Light golden
                  Color(0xFFB56B25), // Mid-tone
                  Color(0xFF8C4B12), // Darker shade
                ],
                stops: [0.0, 0.5, 0.0],
              ),
            ),
          ),
        ),
      ],
    );

    if (onTap != null) {
      return GestureDetector(
        onTap: onTap,
        child: borderedImage,
      );
    } else {
      return borderedImage;
    }
  }
}

