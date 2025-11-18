import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/help_center/domain/help_center_repository_impl.dart';
import 'package:daiv/module/help_center/presentation/bloc/help_center_state.dart';
import 'package:daiv/module/help_center/presentation/widgets/help_center_card.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

import '../bloc/help_center_bloc.dart';
import '../bloc/help_center_event.dart';
import '../widgets/faq_list_widget.dart';

class HelpCenterScreen extends StatefulWidget {
  const HelpCenterScreen({super.key});

  @override
  State<HelpCenterScreen> createState() => _HelpCenterScreenState();
}

class _HelpCenterScreenState extends State<HelpCenterScreen> {
  final TextEditingController _search = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;

    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return CustomScaffold(
      resizeToAvoidBottomInset: false,
      appBar: CustomAppBar(
        title: appLocalizations.helpCentre,
        titleStyle: style.bold18,
      ),
      body: Container(
        // decoration: const BoxDecoration(
        //   image: DecorationImage(
        //     image: AssetImage(
        //       AssetsPath.bg,
        //     ),
        //     fit: BoxFit.fill,
        //   ),
        // ),
        child: BlocProvider(
          create: (context) =>
              HelpCenterBloc(HelpCenterRepositoryImpl())..add(FetchFaq()),
          child: SafeArea(
            child: BlocBuilder<HelpCenterBloc, HelpCenterState>(
              builder: (context, state) {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 48.h,
                        alignment: Alignment.topCenter,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.5),
                              spreadRadius: 0,
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: TextField(
                          onChanged: (text) {
                            context
                                .read<HelpCenterBloc>()
                                .add(SearchFaq(query: text));
                          },
                          controller: _search,
                          style: style.regular12!.copyWith(
                            color: const Color(0xff67687C),
                          ),
                          textAlignVertical: TextAlignVertical.top,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: appLocalizations.search,
                            hintStyle: style.regular12!.copyWith(
                              color: const Color(0xff67687C),
                            ),
                            prefixIcon: const Icon(
                              CupertinoIcons.search,
                              color: const Color(0xff67687C),
                            ),
                          ),
                        ),
                      ),
                      24.hGap,
                      GestureDetector(
                        onTap: () => context.push(Routes.reportIssueScreen),
                        child: HelpCenterCard(
                          cardName: appLocalizations.raiseAnIssue,
                        ),
                      ),
                       4.hGap,
                      // GestureDetector(
                      //   onTap: () => context.push(Routes.orderRelatedIssues),
                      //   child: const HelpCenterCard(
                      //     cardName: 'Order Related Issues',
                      //     // Order Related Issues,
                      //   ),
                      // ),
                      24.hGap,
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: TextWidget(
                          textContent: appLocalizations.faqs,
                          tStyle: style.bold16!.copyWith(
                            color: const Color(0xff363B4B),
                          ),
                        ),
                      ),
                      24.hGap,
                      const Expanded(child: FaqListWidget()),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
