import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/help_center/presentation/widgets/issues_card.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';

class OrderRelatedIssues extends StatefulWidget {
  const OrderRelatedIssues({super.key});

  @override
  State<OrderRelatedIssues> createState() => _OrderRelatedIssuesState();
}

class _OrderRelatedIssuesState extends State<OrderRelatedIssues>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  @override
  void initState() {
    _tabController = TabController(length: 4, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return CustomScaffold(
      appBar: CustomAppBar(title: 'Order related Issues'),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              AssetsPath.bg,
            ),
            fit: BoxFit.fill,
          ),
        ),
        child: SafeArea(
            child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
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
                  labelPadding: EdgeInsets.zero,
                  indicator: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        spreadRadius: 1,
                        blurRadius: 5,
                        offset: const Offset(0, 3),
                      )
                    ],
                  ),
                  tabs: const [
                    Tab(
                      text: 'All',
                    ),
                    Tab(
                      text: 'Successful',
                    ),
                    Tab(
                      text: 'Cancelled',
                    ),
                    Tab(
                      text: 'Pending',
                    ),
                  ],
                ),
              ),
              24.hGap,
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    ListView.separated(
                      itemCount: 10,
                      separatorBuilder: (context, index) {
                        return 20.hGap;
                      },
                      itemBuilder: (context, index) {
                        return const IssuesCard(
                          cardName: '',
                          isSuccess: false,
                          showSuccess: true,
                        );
                      },
                    ),
                    ListView.separated(
                      itemCount: 10,
                      separatorBuilder: (context, index) {
                        return 20.hGap;
                      },
                      itemBuilder: (context, index) {
                        return const IssuesCard(
                          cardName: '',
                          isSuccess: true,
                          showSuccess: true,
                        );
                      },
                    ),
                    ListView.separated(
                      itemCount: 10,
                      separatorBuilder: (context, index) {
                        return 20.hGap;
                      },
                      itemBuilder: (context, index) {
                        return const IssuesCard(
                          cardName: '',
                          isSuccess: false,
                          showSuccess: true,
                        );
                      },
                    ),
                    ListView.separated(
                      itemCount: 10,
                      separatorBuilder: (context, index) {
                        return 20.hGap;
                      },
                      itemBuilder: (context, index) {
                        return const IssuesCard(
                          cardName: '',
                          isSuccess: true,
                          showSuccess: true,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        )),
      ),
    );
  }
}
