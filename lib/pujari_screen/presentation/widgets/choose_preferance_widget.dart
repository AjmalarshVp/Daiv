import 'package:flutter/material.dart';
import '../../../utils/common_widgets/common_border_widget.dart';

class CreatePreferWidget extends StatefulWidget {
  final String prize;
  final String name;
  final bool isSelected;
  final VoidCallback onSelected;

  CreatePreferWidget({
    required this.prize,
    required this.name,
    required this.isSelected,
    required this.onSelected,
  });

  @override
  State<CreatePreferWidget> createState() => _CreatePreferWidgetState();
}

class _CreatePreferWidgetState extends State<CreatePreferWidget> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onSelected,
      child: Padding(
        padding: const EdgeInsets.only(left: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomPaint(
              painter: GradientBorderPainter(),
              child: Container(
                width: 172.5,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Stack(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.prize,
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            widget.name,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.black,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                      Positioned(
                        top: -10,
                        right: 0,
                        child: Radio<bool>(
                          value: true,
                          groupValue: widget.isSelected,
                          activeColor: Color(0xFFCD9738),
                          onChanged: (_) => widget.onSelected(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
