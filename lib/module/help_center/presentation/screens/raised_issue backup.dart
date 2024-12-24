// import 'package:daiv/common_import.dart';
// import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
// import 'package:daiv/module/help_center/presentation/widgets/issues_card.dart';
// import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
// import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
// import 'package:daiv/utils/constants/assets_path.dart';
// import 'package:daiv/utils/constants/routes_name.dart';
// import 'package:daiv/utils/extensions/num_extensions.dart';
// import 'package:go_router/go_router.dart';
//
// import '../widgets/raised_issues_card.dart';
//
// class RaisedIssueScreen extends StatefulWidget {
//   const RaisedIssueScreen({super.key});
//
//   @override
//   State<RaisedIssueScreen> createState() => _RaisedIssueScreenState();
// }
//
// class _RaisedIssueScreenState extends State<RaisedIssueScreen>
//     with SingleTickerProviderStateMixin {
//   late TabController _tabController;
//   @override
//   void initState() {
//     _tabController = TabController(length: 2, vsync: this);
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     //final style = theme.extension<TextStyleThemeExtension>()!;
//     return CustomScaffold(
//       appBar: CustomAppBar(
//         title: 'Raised Issues',
//         action: [
//           GestureDetector(
//             onTap: () => context.push(Routes.reportIssueScreen),
//             child: const Text(
//               'Report issue',
//             ),
//           ),
//           15.wGap,
//         ],
//       ),
//       body: Container(
//         decoration: const BoxDecoration(
//           image: DecorationImage(
//             image: AssetImage(
//               AssetsPath.bg,
//             ),
//             fit: BoxFit.fill,
//           ),
//         ),
//         child: SafeArea(
//             child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 15.w),
//           child: Column(
//             children: [
//
//
//
//
//
//               SizedBox(
//                 height: 32.h,
//                 child: TabBar(
//                   controller: _tabController,
//                   dividerColor: Colors.transparent,
//                   labelStyle: theme
//                       .extension<TextStyleThemeExtension>()!
//                       .bold14!
//                       .copyWith(
//                         color: const Color(0xffEC9F4F),
//                       ),
//                   unselectedLabelStyle: theme
//                       .extension<TextStyleThemeExtension>()!
//                       .bold14!
//                       .copyWith(
//                         color: const Color(0xff8D8E9F),
//                       ),
//                   indicatorSize: TabBarIndicatorSize.tab,
//                   indicator: BoxDecoration(
//                     borderRadius: BorderRadius.circular(8),
//                     color: Colors.white,
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.3),
//                         spreadRadius: 1,
//                         blurRadius: 5,
//                         offset: const Offset(0, 3),
//                       )
//                     ],
//                   ),
//                   tabs: const [
//                     Tab(
//                       text: 'Open',
//                     ),
//                     Tab(
//                       text: 'Close',
//                     ),
//                   ],
//                 ),
//               ),
//               24.hGap,
//               Expanded(
//                 child: TabBarView(
//                   controller: _tabController,
//                   children: [
//                     ListView.separated(
//                       itemCount: 10,
//                       separatorBuilder: (context, index) {
//                         return 20.hGap;
//                       },
//                       itemBuilder: (context, index) {
//                         return const IssuesCard(
//                           cardName: '',
//                           isSuccess: false,
//                           showSuccess: false,
//                         );
//                       },
//                     ),
//                     ListView.separated(
//                       itemCount: 10,
//                       separatorBuilder: (context, index) {
//                         return 20.hGap;
//                       },
//                       itemBuilder: (context, index) {
//                         return const IssuesCard(
//                           cardName: '',
//                           isSuccess: false,
//                           showSuccess: false,
//                         );
//                       },
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         )),
//       ),
//     );
//   }
// }
