import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class NotificationCardS extends StatelessWidget {
  const NotificationCardS({
    super.key,
    required this.path,
    required this.title,
    required this.timestamp,
    required this.description,
    required this.buttonText,
    required this.imagePath,
    this.showTopRightIcon = false,
    this.iconText,
  });

  final String path;
  final String title;
  final String timestamp;
  final String description;
  final String buttonText;
  final String imagePath;
  final bool showTopRightIcon;
  final String? iconText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    return GestureDetector(
      onTap: () {
        if (path == Routes.astroLandingScreen) {
          context.push(Routes.astroLandingScreen, extra: true);
        } else if (path == '/reelsLandingPage') {
          context.go(Routes.mainTab, extra: 2);
        } else if (path == Routes.homeScreen) {
          context.go(Routes.homeScreen, extra: true);
        } else {
          context.push(path);
        }
      },
      // child: DecoratedBox(
      //   decoration: BoxDecoration(
      //     // boxShadow: [
      //     //   BoxShadow(
      //     //     color: Colors.grey.withOpacity(0.5),
      //     //     spreadRadius: 0,
      //     //     blurRadius: 10,
      //     //     offset: const Offset(0, 5),
      //     //   ),
      //     // ],
      //     // gradient: LinearGradient(
      //     //   colors: [Colors.blue.shade300, Colors.blue.shade700],
      //     //   begin: Alignment.topLeft,
      //     //   end: Alignment.bottomRight,
      //     // ),
      //     borderRadius: BorderRadius.circular(20),
      //   ),
      child: CustomPaint(
        // painter: GradientBorderPainter(),
        child: Stack(children: [
          Container(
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
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextWidget(
                            textContent: title,
                            tStyle: style.bold16!.copyWith(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (showTopRightIcon)
                            Row(
                              children: [
                                Container(
                                  height: 4,
                                  width: 4,
                                  decoration: BoxDecoration(
                                    color: Color(0xffCD9738),
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color:
                                            Color(0xFFCD9738).withOpacity(0.2),
                                        blurRadius: 0.3,
                                      ),
                                      BoxShadow(
                                        color:
                                            Color(0xFFCD9738).withOpacity(0.4),
                                        blurRadius: 0.6,
                                      ),
                                      BoxShadow(
                                        color:
                                            Color(0xFFCD9738).withOpacity(0.6),
                                        blurRadius: 2.09,
                                      ),
                                      BoxShadow(
                                        color:
                                            Color(0xFFCD9738).withOpacity(0.8),
                                        blurRadius: 4.18,
                                      ),
                                      BoxShadow(
                                        color:
                                            Color(0xFFCD9738).withOpacity(1.0),
                                        blurRadius: 7.16,
                                      ),
                                      BoxShadow(
                                        color:
                                            Color(0xFFCD9738).withOpacity(1.0),
                                        blurRadius: 12.53,
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 10),
                                if (iconText != null)
                                  Text(
                                    iconText!,
                                    style: style.bold12?.copyWith(
                                      color: Color(0xffCD9738),
                                    ),
                                  ),
                              ],
                            ),
                        ],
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
                        onPressed: () {
                          if (path == Routes.astroLandingScreen) {
                            context.push(Routes.astroLandingScreen,
                                extra: true);
                          } else if (path == '/reelsLandingPage') {
                            context.go(Routes.mainTab, extra: 2);
                          } else if (path == Routes.homeScreen) {
                            context.go(Routes.homeScreen, extra: true);
                          } else {
                            context.push(path);
                          }
                        },
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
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
                              color: const Color(0xffAE6F29),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 20),
                imagePath.isNotEmpty
                    ? Image.asset(
                        imagePath,
                        height: 120,
                        width: 120,
                        fit: BoxFit.contain,
                      )
                    : const SizedBox.shrink(),
              ],
            ),
          ),
        ]),
      ),
      // ),
    );
  }
}
