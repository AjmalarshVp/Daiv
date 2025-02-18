import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../config/ui_themes/style/custom_card_gradients.dart';
import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../bloc/help_center_bloc.dart';
import '../bloc/help_center_state.dart';

class RaisedIssueListWidget extends StatelessWidget {
  const RaisedIssueListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final TextStyleThemeExtension textStyleExtension =
        Theme.of(context).extension<TextStyleThemeExtension>()!;

    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;
    return BlocBuilder<HelpCenterBloc, HelpCenterState>(
      builder: (context, state) {
        if (state is ReportAnIssueLoadingState) {
          return Center(child: Text(appLocalization.loading));
        } else if (state is ReportAnIssueLoadedState) {
          final raisedIssues = state.issues;

          return ListView.separated(
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            itemCount: raisedIssues.length,
            itemBuilder: (context, i) {
              final issue = raisedIssues[i];

              return DecoratedBox(
                decoration: BoxDecoration(
                  gradient: theme
                      .extension<CustomCardTheme>()!
                      .outLineDisableBorderGradient,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Container(
                  height: 121.h,
                  width: MediaQuery.sizeOf(context).width,
                  margin: const EdgeInsets.all(1),
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.white,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextWidget(
                              maxLines: 1,
                              overFlow: TextOverflow.ellipsis,
                              textContent: issue.name ?? 'No Name',
                              tStyle: style.bold18!.copyWith(
                                color: Colors.black,
                              ),
                            ),
                            TextWidget(
                              maxLines: 1,
                              overFlow: TextOverflow.ellipsis,
                              textContent:
                                  (issue.createdAt ?? 'Unknown Location')
                                      .toString(),
                              tStyle: style.medium13!.copyWith(
                                color: const Color(0xff67687C),
                              ),
                            ),
                            TextWidget(
                              maxLines: 1,
                              overFlow: TextOverflow.ellipsis,
                              textContent:
                                  (issue.updatedAt ?? appLocalization.open).toString(),
                              tStyle: style.medium11!.copyWith(
                                color: const Color(0xff8D8E9F),
                              ),
                            ),
                            Row(
                              children: [
                                CustomSvgIcons(
                                  height: 14.h,
                                  icon: SvgIcons.locationIcon,
                                  color: const Color(0xffAE6F29),
                                ),
                                5.wGap,
                                TextWidget(
                                  maxLines: 1,
                                  overFlow: TextOverflow.ellipsis,
                                  textContent: issue.type ?? 'Unknown Location',
                                  tStyle: style.semiBold12!.copyWith(
                                    color: const Color(0xffAE6F29),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        } else if (state is ReportAnIssueErrorState) {
          return Center(child: Text(state.error));
        } else {
          return Center(child: Text(appLocalization.noRaisedIssues));
        }
      },
    );
  }
}
