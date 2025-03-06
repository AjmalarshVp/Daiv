import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../domain/help_center_repository_impl.dart';
import '../bloc/help_center_bloc.dart';
import '../bloc/help_center_event.dart';
import '../bloc/help_center_state.dart';
import '../widgets/raised_issues_card.dart';

class RaisedIssueScreen extends StatefulWidget {
  const RaisedIssueScreen({super.key});

  @override
  State<RaisedIssueScreen> createState() => _RaisedIssueScreenState();
}

class _RaisedIssueScreenState extends State<RaisedIssueScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appLocalization = AppLocalizations.of(context)!;
    return CustomScaffold(
      appBar: CustomAppBar(
        title: appLocalization.raisedIssues,
        action: [
          GestureDetector(
            onTap: () => context.push(Routes.reportIssueScreen),
            child: Text(appLocalization.reportAnIssue),
          ),
          15.wGap,
        ],
      ),
      body: Container(
        // decoration: const BoxDecoration(
        //   image: DecorationImage(
        //     image: AssetImage(AssetsPath.bg),
        //     fit: BoxFit.fill,
        //   ),
        // ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: BlocProvider(
              create: (context) => HelpCenterBloc(HelpCenterRepositoryImpl())
                ..add(FetchReportAnIssue()),
              child: BlocConsumer<HelpCenterBloc, HelpCenterState>(
                listener: (context, state) {
                  if (state is ReportAnIssueLoadingState) {
                    // Handle loading state here
                  } else if (state is ReportAnIssueErrorState) {
                    // Handle error state here
                  }
                },
                builder: (context, state) {
                  if (state is ReportAnIssueLoadedState) {
                    return Column(
                      children: [
                        SizedBox(
                          height: 32.h,
                          child: TabBar(
                            controller: _tabController,
                            dividerColor: Colors.transparent,
                            labelStyle: theme
                                .extension<TextStyleThemeExtension>()!
                                .bold14!
                                .copyWith(
                              color: const Color(0xffEC9F4F),
                            ),
                            unselectedLabelStyle: theme
                                .extension<TextStyleThemeExtension>()!
                                .bold14!
                                .copyWith(
                              color: const Color(0xff8D8E9F),
                            ),
                            indicatorSize: TabBarIndicatorSize.tab,
                            indicator: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.3),
                                  spreadRadius: 1,
                                  blurRadius: 5,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            tabs: [
                              Tab(
                                text: appLocalization.open,
                              ),
                              Tab(
                                text: appLocalization.close,
                              ),
                            ],
                          ),
                        ),
                        24.hGap,
                        Expanded(
                          child: TabBarView(
                            controller: _tabController,
                            children: [
                              // Open Tab Content
                              if (state is ReportAnIssueLoadingState)
                                const Center(child: CircularProgressIndicator()),
                              if (state is ReportAnIssueLoadedState)
                                const RaisedIssueListWidget(),
                              Center(
                                child: Text(appLocalization.noResultsFound),
                              ),
                            ],
                          ),
                        ),
                        if (state is ReportAnIssueErrorState)
                          Center(child: Text(state.issues as String)),
                      ],
                    );
                  } else {
                    return const Center(child: CircularProgressIndicator());
                  }
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}