import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../../common_import.dart';
import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';
import '../bloc/help_center_bloc.dart';
import '../bloc/help_center_state.dart';

class ReportAnIssuesListWidget extends StatelessWidget {
  final ValueChanged<int?> onReasonSelected;
  final int? selectedReasonId;

  const ReportAnIssuesListWidget({
    super.key,
    required this.onReasonSelected,
    this.selectedReasonId,
  });

  @override
  Widget build(BuildContext context) {
    final TextStyleThemeExtension textStyleExtension =
        Theme.of(context).extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;

    return BlocBuilder<HelpCenterBloc, HelpCenterState>(
      buildWhen: (pre, cur) {
        return (cur is ReportAnIssueLoadedState);
      },
      builder: (context, state) {
        if (state is ReportAnIssueLoadingState) {
          return Center(child: Text(appLocalization.loading));
        } else if (state is ReportAnIssueLoadedState) {
          final issues = state.issues; // Using issues instead of reasons

          return ListView.separated(
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            physics: NeverScrollableScrollPhysics(),
            itemCount: issues.length,
            itemBuilder: (context, i) {
              final issue = issues[i]; // Access issue object
              return Align(
                alignment: Alignment.centerLeft, // Align to the left
                child: Container(
                  margin: const EdgeInsets.all(1),
                  child: ReporAnIssuesList(
                    title: issue.name,
                    // Using name from RaisedIssue model
                    value: issue.id,
                    groupValue: selectedReasonId ?? 0,
                    // Use selectedReasonId from parent
                    onChanged: (int? selectedValue) {
                      onReasonSelected(
                          selectedValue); // Notify the parent widget
                    },
                    theme: textStyleExtension,
                    style: textStyleExtension.regular18,
                  ),
                ),
              );
            },
          );
        } else if (state is ReportAnIssueErrorState) {
          return Center(child: Text(state.error));
        } else {
          return const SizedBox();
        }
      },
    );
  }
}

class ReporAnIssuesList extends StatelessWidget {
  final String title;
  final int value;
  final int groupValue;
  final ValueChanged<int?> onChanged;
  final TextStyleThemeExtension theme;
  final TextStyle? style;

  const ReporAnIssuesList({
    Key? key,
    required this.title,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    required this.theme,
    this.style,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 8.0),
      title: Padding(
        padding: const EdgeInsets.all(1.0),
        child: TextWidget(
          textContent: title,
          tStyle: GoogleFonts.manrope(
            fontSize: 15.0,
            fontWeight: FontWeight.w600,
            height: 19.6 / 16.0,
            color: const Color(0xff363B4B),
            decoration: TextDecoration.none,
          ),
          tAlign: TextAlign.start,
        ),
      ),
      leading: Transform.scale(
        scale: 1.0,
        child: Radio<int>(
          value: value,
          groupValue: groupValue,
          onChanged: onChanged,
          activeColor: const Color(0xffCD9738),
        ),
      ),
      visualDensity: VisualDensity.compact,
      minLeadingWidth: 0,
    );
  }
}
