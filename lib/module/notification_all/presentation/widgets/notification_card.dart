import 'package:flutter/material.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';

import '../../../../config/ui_themes/style/text_style_theme_extension.dart';

class NotificationCardS extends StatelessWidget {
  const NotificationCardS({
    super.key,
    required this.onPressed,
    required this.title,
    required this.timestamp,
    required this.description,
    required this.buttonText,
    required this.imagePath,
  });

  final VoidCallback onPressed;
  final String title;
  final String timestamp;
  final String description;
  final String buttonText;
  final String imagePath;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    return GestureDetector(
      onTap: onPressed,
      child: DecoratedBox(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 0,
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
          // gradient: LinearGradient(
          //   colors: [Colors.blue.shade300, Colors.blue.shade700],
          //   begin: Alignment.topLeft,
          //   end: Alignment.bottomRight,
          // ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Container(
          margin: const EdgeInsets.all(1),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextWidget(
                      textContent: title,
                      tStyle: style.extraBold18!.copyWith(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextWidget(
                      textContent: timestamp,
                      tStyle: style.regular11!.copyWith(
                        color: Colors.grey.shade500,
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextWidget(
                      textContent: description,
                      tStyle: style.regular14!.copyWith(
                        color: Colors.black,
                        // fontWeight: FontWeight.bold,
                      ),
                      tAlign: TextAlign.left,
                    ),
                    const SizedBox(height: 10),
                    TextButton(
                      onPressed: onPressed,
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero, // Remove default padding
                        alignment: Alignment.centerLeft,
                      ),
                      child: Container(
                        decoration: const BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: Color(0xffAE6F29),
                              width: 1.0,
                            ),
                          ),
                        ),
                        padding: const EdgeInsets.only(bottom: 2),
                        child: TextWidget(
                          textContent: buttonText,
                          tStyle: style.regular14!.copyWith(
                            color: Color(0xffAE6F29),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 20),
              // Display the image only if it exists
              imagePath.isNotEmpty
                  ? Image.asset(
                imagePath,
                height: 120,
                width: 120,
                fit: BoxFit.contain,
              )
                  : const SizedBox.shrink(), // If no image, do not show anything
            ],
          ),
        ),
      ),
    );
  }
}
