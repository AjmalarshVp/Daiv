// import 'package:daiv/common_import.dart';
// import 'package:daiv/config/ui_themes/style/custom_card_gradients.dart';
// import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
// import 'package:daiv/module/help_center/domain/help_center_repository_impl.dart';
// import 'package:daiv/module/help_center/presentation/bloc/help_center_state.dart';
// import 'package:daiv/module/help_center/presentation/widgets/help_center_card.dart';
// import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
// import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
// import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
// import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
// import 'package:daiv/utils/constants/assets_path.dart';
// import 'package:daiv/utils/constants/routes_name.dart';
// import 'package:daiv/utils/extensions/num_extensions.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:go_router/go_router.dart';
//
// import '../bloc/help_center_bloc.dart';
// import '../bloc/help_center_event.dart';
//
// class HelpCenterScreen extends StatefulWidget {
//   const HelpCenterScreen({super.key});
//
//   @override
//   State<HelpCenterScreen> createState() => _HelpCenterScreenState();
// }
//
// class _HelpCenterScreenState extends State<HelpCenterScreen> {
//   final TextEditingController _search = TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final style = theme.extension<TextStyleThemeExtension>()!;
//     return BlocProvider(
//       create: (context) =>
//       HelpCenterBloc(HelpCenterRepositoryImpl())
//         ..add(FetchFaq()),
//       child: BlocConsumer<HelpCenterBloc, HelpCenterState>(
//         listener: (context, state) {
//           // TODO: implement listener
//         },
//         builder: (context, state) {
//           return CustomScaffold(
//             resizeToAvoidBottomInset: false,
//             appBar: CustomAppBar(
//               title: 'Help Centre',
//             ),
//             body: Container(
//               decoration: const BoxDecoration(
//                 image: DecorationImage(
//                   image: AssetImage(
//                     AssetsPath.bg,
//                   ),
//                   fit: BoxFit.fill,
//                 ),
//               ),
//               child: SafeArea(
//                 child: Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 15.w),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Container(
//                         height: 48.h,
//                         alignment: Alignment.topCenter,
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(8),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.grey.withOpacity(0.5),
//                               spreadRadius: 0,
//                               blurRadius: 10,
//                               offset: const Offset(0, 5),
//                             ),
//                           ],
//                         ),
//                         child: TextField(
//                           onChanged: (text) {
//                             //
//                           },
//                           controller: _search,
//                           style: theme
//                               .extension<TextStyleThemeExtension>()!
//                               .regular12!
//                               .copyWith(
//                             color: const Color(0xff67687C),
//                           ),
//                           textAlignVertical: TextAlignVertical.top,
//                           decoration: InputDecoration(
//                             border: InputBorder.none,
//                             focusedErrorBorder: InputBorder.none,
//                             focusedBorder: InputBorder.none,
//                             enabledBorder: InputBorder.none,
//                             errorBorder: InputBorder.none,
//                             hintText: 'Search',
//                             hintStyle: theme
//                                 .extension<TextStyleThemeExtension>()!
//                                 .regular12!
//                                 .copyWith(
//                               color: const Color(0xff67687C),
//                             ),
//                             prefixIcon: CustomSvgIcons(
//                               icon: SvgIcons.searchIcon,
//                               height: 15.h,
//                             ),
//                           ),
//                         ),
//                       ),
//                       24.hGap,
//                       GestureDetector(
//                         onTap: () => context.push(Routes.raisedIssueScreen),
//                         child: const HelpCenterCard(
//                           cardName: 'IssuesCard',
//                         ),
//                       ),
//                       24.hGap,
//                       GestureDetector(
//                         onTap: () => context.push(Routes.orderRelatedIssues),
//                         child: const HelpCenterCard(
//                           cardName: 'Order Related Issues',
//                         ),
//                       ),
//                       24.hGap,
//                       TextWidget(
//                         textContent: 'FAQs',
//                         tStyle: style.bold16!.copyWith(
//                           color: const Color(0xff363B4B),
//                         ),
//                       ),
//                       24.hGap,
//                       SizedBox(
//                         height: 500.h,
//                         child: ListView.separated(
//                           separatorBuilder: (context, index) {
//                             return 10.hGap;
//                           },
//                           itemCount: 10,
//                           itemBuilder: (context, i) {
//                             return DecoratedBox(
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(8),
//                                 gradient: theme
//                                     .extension<CustomCardTheme>()!
//                                     .outLineDisableBorderGradient,
//                               ),
//                               child: Container(
//                                 margin: const EdgeInsets.all(1),
//                                 decoration: BoxDecoration(
//                                   color: Colors.white,
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 child:
//
//
//                                 ExpansionTile(
//                                   onExpansionChanged: (bool expanded) {},
//                                   iconColor: const Color(0xff8D8E9F),
//                                   collapsedIconColor: const Color(0xff8D8E9F),
//                                   title: TextWidget(
//                                     tAlign: TextAlign.left,
//                                     textContent:
//                                     'question?',
//                                     tStyle: style.bold16!,
//                                   ),
//                                   children: [
//                                     Padding(
//                                       padding: EdgeInsets.symmetric(
//                                           horizontal: 16.w, vertical: 8.h),
//                                       child: TextWidget(
//                                         tAlign: TextAlign.left,
//                                         textContent:
//                                         'Answer',
//                                         tStyle: style.medium14!.copyWith(
//                                           color: const Color(0xff8D8E9F),
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             );
//                           },
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
