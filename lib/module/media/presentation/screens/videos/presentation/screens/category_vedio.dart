// import 'package:daiv/common_import.dart';
// import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
// import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
// import 'package:daiv/utils/common_widgets/custom_bottom_sheet.dart';
// import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
// import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
// import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
// import 'package:daiv/utils/constants/assets_path.dart';
// import 'package:daiv/utils/extensions/num_extensions.dart';
// import 'package:go_router/go_router.dart';
//
// class CategoryVideo extends StatefulWidget {
//   const CategoryVideo({super.key, required this.name});
//   final String name;
//
//   @override
//   State<CategoryVideo> createState() => _CategoryVideoState();
// }
//
// class _CategoryVideoState extends State<CategoryVideo> {
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final style = theme.extension<TextStyleThemeExtension>()!;
//     return CustomScaffold(
//       backgroundColor: Colors.white,
//       appBar: CustomAppBar(
//         onBackPressed: () {
//           context.pop();
//         },
//         title: widget.name,
//         action: [
//           CustomSvgIcons(
//             icon: SvgIcons.searchIcon,
//           ),
//           25.wGap,
//           CustomSvgIcons(
//             icon: SvgIcons.notificationIcon,
//           ),
//           25.wGap,
//           CustomSvgIcons(
//             icon: SvgIcons.heartIcon,
//             color: const Color(0xff67687C),
//           ),
//           15.wGap,
//         ],
//       ),
//       body: SafeArea(
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 15.w),
//           child: Column(
//             children: [
//               10.hGap,
//               SizedBox(
//                 height: 690.h,
//                 child: ListView.separated(
//                   separatorBuilder: (context, i) {
//                     return 12.hGap;
//                   },
//                   itemCount: 10,
//                   itemBuilder: (_, index) {
//                     return Container(
//                       padding: EdgeInsets.only(right: 10.w),
//                       height: 120.h,
//                       child: Row(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Container(
//                             height: 120.h,
//                             width: 164.w,
//                             padding: EdgeInsets.only(
//                                 top: 82.h, bottom: 12.h, right: 12.w, left: 98),
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(12),
//                               image: const DecorationImage(
//                                 image: AssetImage(
//                                   AssetsPath.yMari,
//                                 ),
//                                 fit: BoxFit.fill,
//                               ),
//                             ),
//                             child: Container(
//                               alignment: Alignment.center,
//                               decoration: BoxDecoration(
//                                 color: Colors.black,
//                                 borderRadius: BorderRadius.circular(4),
//                               ),
//                               child: TextWidget(
//                                 textContent: '05:30',
//                                 tStyle: style.medium14!.copyWith(
//                                   color: Colors.white,
//                                 ),
//                               ),
//                             ),
//                           ),
//                           Column(
//                             children: [
//                               2.hGap,
//                               SizedBox(
//                                 height: 36.h,
//                                 width: 126.w,
//                                 child: TextWidget(
//                                   textContent: 'Understanding Rahu  and Ketu',
//                                   tAlign: TextAlign.left,
//                                   overFlow: TextOverflow.ellipsis,
//                                   maxLines: 2,
//                                   tStyle: style.semiBold12!.copyWith(
//                                     color: Colors.black,
//                                   ),
//                                 ),
//                               ),
//                               5.hGap,
//                               SizedBox(
//                                 width: 126.w,
//                                 child: TextWidget(
//                                   textContent:
//                                       'Vorem ipsum dolor sit amet, consectetur adipiscing elit.',
//                                   tAlign: TextAlign.left,
//                                   overFlow: TextOverflow.ellipsis,
//                                   maxLines: 4,
//                                   tStyle: style.regular11!.copyWith(
//                                     color: const Color(0xff67687C),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                           CustomSvgIcons(
//                             icon: SvgIcons.menuThreeDot,
//                           ),
//                         ],
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   void _showCustomBottomSheet(
//     BuildContext ctx,
//     String songId,
//     String playlistId,
//   ) {
//     final theme = Theme.of(context);
//
//     showModalBottomSheet(
//       backgroundColor: theme.cardColor,
//       elevation: 0,
//       context: ctx,
//       isScrollControlled: true,
//       builder: (BuildContext context) {
//         return CustomBottomSheetContent(
//           height: 180.h,
//           widget: SizedBox(
//             width: MediaQuery.of(context).size.width,
//             child: Column(
//               children: [
//                 GestureDetector(
//                   onTap: () {
//                     context.pop();
//                   },
//                   child: Row(
//                     children: [
//                       CustomSvgIcons(
//                         icon: SvgIcons.addQueueIcon,
//                         color: theme
//                             .extension<CustomColors>()!
//                             .grayColors
//                             .secondColor,
//                       ),
//                       10.wGap,
//                       TextWidget(
//                         textContent: appLocalizations.playNextInQueue,
//                         tStyle: theme
//                             .extension<TextStyleThemeExtension>()!
//                             .medium14Grey!,
//                       )
//                     ],
//                   ),
//                 ),
//                 15.hGap,
//                 GestureDetector(
//                   onTap: () {
//                     _bloc.add(AddToShakeEvent(id: songId));
//                     if (widget.argument.isShakeToPlay) {
//                       _bloc.add(GetShakePlaylist(needSongToPlay: false));
//                     } else {
//                       _bloc.add(
//                         GetUserPlaylistById(
//                           id: widget.argument.id,
//                         ),
//                       );
//                     }
//                     context.pop();
//                   },
//                   child: Row(
//                     children: [
//                       CustomSvgIcons(
//                         icon: SvgIcons.shakeIcon,
//                         color: theme
//                             .extension<CustomColors>()!
//                             .grayColors
//                             .secondColor,
//                       ),
//                       10.wGap,
//                       TextWidget(
//                         textContent: appLocalizations.addToShakeToPlay,
//                         tStyle: theme
//                             .extension<TextStyleThemeExtension>()!
//                             .medium14Grey!,
//                       )
//                     ],
//                   ),
//                 ),
//                 if (!widget.argument.isShakeToPlay) ...[
//                   15.hGap,
//                   GestureDetector(
//                     onTap: () {
//                       _bloc.add(AddSongToPlaylistEvent(
//                           songId: songId, playlistId: playlistId));
//                       if (widget.argument.isShakeToPlay) {
//                         _bloc.add(GetShakePlaylist(needSongToPlay: false));
//                       } else {
//                         _bloc.add(GetUserPlaylistById(
//                           id: widget.argument.id,
//                         ));
//                       }
//                       context.pop();
//                     },
//                     child: Row(
//                       children: [
//                         CustomSvgIcons(
//                           icon: SvgIcons.addPlaylistIcon,
//                           color: theme
//                               .extension<CustomColors>()!
//                               .grayColors
//                               .secondColor,
//                         ),
//                         10.wGap,
//                         TextWidget(
//                           textContent: appLocalizations.removeFromPlaylist,
//                           tStyle: theme
//                               .extension<TextStyleThemeExtension>()!
//                               .medium14Grey!,
//                         )
//                       ],
//                     ),
//                   ),
//                 ],
//                 15.hGap,
//                 Row(
//                   children: [
//                     CustomSvgIcons(
//                       icon: SvgIcons.shareIcon,
//                       color: theme
//                           .extension<CustomColors>()!
//                           .grayColors
//                           .secondColor,
//                     ),
//                     10.wGap,
//                     TextWidget(
//                       textContent: appLocalizations.share,
//                       tStyle: theme
//                           .extension<TextStyleThemeExtension>()!
//                           .medium14Grey!,
//                     )
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }
