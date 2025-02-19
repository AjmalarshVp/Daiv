import 'package:daiv/module/help_center/presentation/bloc/help_center_bloc.dart';
import 'package:daiv/module/help_center/presentation/bloc/help_center_state.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';

class FaqListWidget extends StatelessWidget {
  const FaqListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;
    return BlocBuilder<HelpCenterBloc, HelpCenterState>(
      builder: (context, state) {
        if (state is HelpCenterLoadingState) {
          return Center(child: Text(appLocalization.loading));
        } else if (state is HelpCenterFaqLoadedState) {
          final faqs = state.faqs.content;
          final query = state.query; // Retrieve the current search query

          final filteredFaqs = query.isEmpty
              ? faqs //  all FAQs
              : faqs
                  .where((faq) =>
                      faq.question
                          ?.toLowerCase()
                          .contains(query.toLowerCase()) ??
                      false)
                  .toList();


          return ListView.separated(
            separatorBuilder: (context, index) => 10.hGap,
            itemCount: filteredFaqs.length,
            itemBuilder: (context, i) {
              final faq = filteredFaqs[i];
              return Container(
                margin: const EdgeInsets.all(1),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ExpansionTile(
                  onExpansionChanged: (bool expanded) {},
                  iconColor: const Color(0xff8D8E9F),
                  collapsedIconColor: const Color(0xff8D8E9F),
                  title: RichText(
                    text: TextSpan(
                      style: style.bold16,
                      children: highlightQuery(faq.question ?? appLocalization.noQuestion,
                          query, Theme.of(context).textTheme.bodyLarge!),
                    ),
                  ),

                  // RichText(
                  //   text: TextSpan(
                  //     children: highlightQuery(faq.question ?? 'No Question',
                  //         query, Theme.of(context).textTheme.bodyLarge!),
                  //   ),
                  // ),
                  children: [
                    Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                      child: TextWidget(
                        tAlign: TextAlign.left,
                        textContent: faq.answer ?? appLocalization.noAnswer,
                        tStyle: style.medium14!.copyWith(
                          color: const Color(0xff8D8E9F),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        } else {
          return Center(child: Text(appLocalization.noFaqsAvailable));
        }
      },
    );
  }

  List<TextSpan> highlightQuery(String text, String query, TextStyle style) {
    if (query.isEmpty) return [TextSpan(text: text, style: style)];

    final matches = text.toLowerCase().allMatches(query.toLowerCase());
    if (matches.isEmpty) return [TextSpan(text: text, style: style)];

    List<TextSpan> spans = [];
    int lastMatchEnd = 0;

    for (final match in matches) {
      if (match.start > lastMatchEnd) {
        spans.add(TextSpan(
            text: text.substring(lastMatchEnd, match.start), style: style));
      }
      spans.add(TextSpan(
        text: text.substring(match.start, match.end),
      ));
      lastMatchEnd = match.end;
    }

    if (lastMatchEnd < text.length) {
      spans.add(TextSpan(text: text.substring(lastMatchEnd), style: style));
    }

    return spans;
  }
}
