import 'package:flutter/material.dart';
import 'package:daiv/utils/common_widgets/common_border.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';

class MeditationLevelWidget extends StatefulWidget {
  final bool isUnlocked;
  final int levelNumber;

  const MeditationLevelWidget({
    Key? key,
    required this.isUnlocked,
    required this.levelNumber,
  }) : super(key: key);

  @override
  State<MeditationLevelWidget> createState() => _MeditationLevelWidgetState();
}

class _MeditationLevelWidgetState extends State<MeditationLevelWidget> {
  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: GradientBorderPainter(),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.6),
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CustomSvgIcons(
              icon: widget.isUnlocked
                  ? SvgIcons.levelUnlockIcon
                  : SvgIcons.levelLockIcon,
              width: 40.0,
              height: 50.0,
            ),
            const SizedBox(height: 20),
            Text(
              'Level ${widget.levelNumber}',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
