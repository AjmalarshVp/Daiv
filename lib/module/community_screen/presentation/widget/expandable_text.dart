import 'package:flutter/material.dart';

class ExpandableText extends StatefulWidget {
  final String text;
  final int maxLines;
  final TextStyle? style;
  final TextAlign textAlign;
  final String readMoreText;
  final String readLessText;
  final Color? linkColor;

  const ExpandableText({
    Key? key,
    required this.text,
    this.maxLines = 3,
    this.style,
    this.textAlign = TextAlign.justify,
    this.readMoreText = 'Read More',
    this.readLessText = 'Show Less',
    this.linkColor,
  }) : super(key: key);

  @override
  State<ExpandableText> createState() => _ExpandableTextState();
}

class _ExpandableTextState extends State<ExpandableText> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final defaultLinkColor = widget.linkColor ?? Theme.of(context).primaryColor;
    final defaultStyle = widget.style ?? const TextStyle();

    return LayoutBuilder(
      builder: (context, constraints) {
        // Check if text overflows
        final span = TextSpan(text: widget.text, style: defaultStyle);
        final tp = TextPainter(
          text: span,
          maxLines: widget.maxLines,
          textAlign: widget.textAlign,
          textDirection: TextDirection.ltr,
        );
        tp.layout(maxWidth: constraints.maxWidth);

        final isTextOverflowing = tp.didExceedMaxLines;

        if (!isTextOverflowing) {
          // If text doesn't overflow, just show the text normally
          return Text(
            widget.text,
            style: defaultStyle,
            textAlign: widget.textAlign,
          );
        }

        if (_isExpanded) {
          // When expanded, show full text with "Show Less" inline at the end
          return Text.rich(
            TextSpan(
              style: defaultStyle,
              children: [
                TextSpan(text: widget.text),
                const TextSpan(text: ' '), // Space before "Show Less"
                WidgetSpan(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _isExpanded = false;
                      });
                    },
                    child: Text(
                      widget.readLessText,
                      style: TextStyle(
                        color: defaultLinkColor,
                        fontWeight: FontWeight.w600,
                        fontSize: defaultStyle.fontSize ?? 14,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            textAlign: widget.textAlign,
          );
        } else {
          // When collapsed, show truncated text with "Read More" inline at the end
          return LayoutBuilder(
            builder: (context, constraints) {
              // Calculate how much text can fit with the "Read More" link
              final linkText = ' ${widget.readMoreText}';
              final linkSpan = TextSpan(
                text: linkText,
                style: TextStyle(
                  color: defaultLinkColor,
                  fontWeight: FontWeight.w600,
                  fontSize: defaultStyle.fontSize ?? 14,
                ),
              );

              final textSpan = TextSpan(
                text: widget.text,
                style: defaultStyle,
              );

              final textPainter = TextPainter(
                text: textSpan,
                maxLines: widget.maxLines,
                textAlign: widget.textAlign,
                textDirection: TextDirection.ltr,
              );
              textPainter.layout(maxWidth: constraints.maxWidth);

              // Find the position where we need to cut the text to fit "Read More"
              final linkTextPainter = TextPainter(
                text: linkSpan,
                textDirection: TextDirection.ltr,
              );
              linkTextPainter.layout();

              final pos = textPainter.getPositionForOffset(
                Offset(
                  constraints.maxWidth - linkTextPainter.width,
                  textPainter.height,
                ),
              );

              final endIndex =
                  textPainter.getOffsetBefore(pos.offset) ?? pos.offset;
              final truncatedText = widget.text.substring(0, endIndex);

              return Text.rich(
                TextSpan(
                  style: defaultStyle,
                  children: [
                    TextSpan(text: truncatedText),
                    const TextSpan(text: ' '), // Ellipsis
                    WidgetSpan(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _isExpanded = true;
                          });
                        },
                        child: Text(
                          linkText,
                          style: TextStyle(
                            color: defaultLinkColor,
                            fontWeight: FontWeight.w600,
                            fontSize: defaultStyle.fontSize ?? 14,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                textAlign: widget.textAlign,
              );
            },
          );
        }
      },
    );
  }
}
