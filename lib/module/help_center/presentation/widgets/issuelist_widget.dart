import 'package:daiv/utils/extensions/num_extensions.dart';

import '../../../../common_import.dart';
import '../../../../config/ui_themes/style/custom_colors.dart';
import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';

class IssueListWidget extends StatelessWidget {
  final List<String> issues;
  final ValueNotifier<String> selectedIssue;

  const IssueListWidget({
    required this.issues,
    required this.selectedIssue,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    return ValueListenableBuilder<String>(
      valueListenable: selectedIssue,
      builder: (context, value, child) {
        return SizedBox(
          height: (issues.length * 48.h) < 590.h ? issues.length * 48.h : 510.h,
          child: ListView.separated(
            itemCount: issues.length,
            itemBuilder: (context, index) {
              final item = issues[index];
              return GestureDetector(
                onTap: () {
                  selectedIssue.value = item;
                },
                child: Row(
                  children: [
                    Container(
                      height: 16.h,
                      width: 16.w,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: value == item
                              ? theme.extension<CustomColors>()!.orangeColors.primary!
                              : const Color(0xff1D1D27),
                        ),
                      ),
                      child: value == item
                          ? Container(
                        margin: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: theme.extension<CustomColors>()!.orangeColors.primary!,
                        ),
                      )
                          : null,
                    ),
                    8.wGap,
                    TextWidget(
                      textContent: item,
                      tStyle: style.semiBold14!.copyWith(color: Colors.black),
                    ),
                  ],
                ),
              );
            },
            separatorBuilder: (context, index) {
              return SizedBox(height: 22.h);
            },
          ),
        );
      },
    );
  }
}
