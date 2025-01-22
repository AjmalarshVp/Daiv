import 'package:flutter/material.dart';

class GradientDivider extends StatefulWidget {
  const GradientDivider({super.key});

  @override
  State<GradientDivider> createState() => _GradientDividerState();
}

class _GradientDividerState extends State<GradientDivider> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      height: 1,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Theme.of(context).primaryColor.withOpacity(0.1),
            Theme.of(context).disabledColor,
          ],
        ),
      ),
    );
  }
}
