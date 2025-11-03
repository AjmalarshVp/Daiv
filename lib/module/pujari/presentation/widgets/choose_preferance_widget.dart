import 'package:daiv/module/favourites/presentation/screens/book_seemore_screen.dart';
import 'package:daiv/utils/common_widgets/common_border.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

class CreatePreferWidget extends StatefulWidget {
  final String prize;
  final String name;
  final bool isSelected;
  final VoidCallback onSelected;
  final bool isDisable;

  CreatePreferWidget({
    required this.prize,
    required this.name,
    required this.isSelected,
    required this.onSelected,
    this.isDisable = false,
  });

  @override
  State<CreatePreferWidget> createState() => _CreatePreferWidgetState();
}

class _CreatePreferWidgetState extends State<CreatePreferWidget> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.isDisable ? null : widget.onSelected,
      child: Builder(builder: (context) {
        return Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomPaint(
                painter: GradientBorderPainter(),
                child: Container(
                  width: 152.w,
                  decoration: BoxDecoration(
                    color: widget.isDisable
                        ? const Color(0xffAD8E8E)
                        : Colors.white,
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
                              '₹ ${widget.prize}',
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
                            onChanged: widget.isDisable
                                ? (_) {}
                                : (_) => widget.onSelected(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
