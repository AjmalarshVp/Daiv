import 'package:daiv/common_import.dart';
import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/core/network/auth_service.dart';
import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:daiv/module/seva/data/explore_temple_model.dart';
import 'package:daiv/module/seva/data/temple_with_sevas_model.dart';
import 'package:daiv/module/seva/domain/seva_repository_impl.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/login_prompt_dialog.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

import '../args/ecplore_temple_by_id.dart';

class TempleExploreWidget extends StatefulWidget {
  TempleExploreWidget({
    super.key,
    required this.temples,
    required this.exploreTemples,
  });

  final List<SevaContent> temples;
  TempleExploreModel? exploreTemples;

  @override
  State<TempleExploreWidget> createState() => _TempleExploreWidgetState();
}

// class _TempleExploreWidgetState extends State<TempleExploreWidget> {
//   List<bool> likedList = [];
//   late SevaBloc sevaBloc;
//   bool isFavLoading = false;
//
//   List<Map<num?, bool?>> favList = [];
//
//   @override
//   void initState() {
//     super.initState();
//     sevaBloc = SevaBloc(SevaRepositoryImpl());
//     likedList = widget.temples.map((e) => e.favourite ?? false).toList();
//
//     favList = widget.temples.map((e) {
//       return {e.templeId: e.favourite ?? false};
//     }).toList();
//
//     for (var i in widget.temples) {
//       likedList.add(i.favourite ?? false);
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//     return BlocProvider.value(
//       value: sevaBloc,
//       child: BlocListener<SevaBloc, SevaState>(
//         listener: (context, state) {
//           if (state is FavLoading) {
//             isFavLoading = true;
//           }
//           if (state is TempleAddedFavState) {
//             isFavLoading = false;
//             if (state.isAdded) {
//               favList = widget.temples.map((e) {
//                 return {e.templeId: e.favourite};
//               }).toList();
//             }
//           }
//         },
//         child: ListView.builder(
//           scrollDirection: Axis.horizontal,
//           itemCount: widget.temples.length > 5 ? 5 : widget.temples.length,
//           shrinkWrap: true,
//           itemBuilder: (BuildContext context, int index) {
//             final temple = widget.temples[index];
//             return GestureDetector(
//               onTap: () => !AuthService.isLoggedIn
//                   ? showLoginPromptDialog(context)
//                   : context.push(
//                       Routes.singleExploreTempleScreen,
//                       extra: temple,
//                     ),
//               child: Padding(
//                 padding: const EdgeInsets.all(10.0),
//                 child: index > 3
//                     ? GestureDetector(
//                         onTap: () {
//                           context.push(
//                             Routes.allExploreTempleScreen,
//                             extra: widget.exploreTemples,
//                           );
//                         },
//                         child: Card(
//                           child: Stack(
//                             children: [
//                               Container(
//                                 decoration: BoxDecoration(
//                                   color: Colors.white.withOpacity(0.5),
//                                   boxShadow: const [],
//                                   // color: Colors.white,
//                                   // color: Colors.white.withOpacity(0.75),
//                                   borderRadius: BorderRadius.circular(12),
//                                 ),
//                                 width: size.width / 1.9,
//                                 child: Padding(
//                                   padding: const EdgeInsets.all(12.0),
//                                   child: Center(
//                                       child: Text(
//                                     "See More All Temples Offering Seva's",
//                                     textAlign: TextAlign.center,
//                                     style: Theme.of(context)
//                                         .extension<TextStyleThemeExtension>()
//                                         ?.bold16!
//                                         .copyWith(
//                                             color:
//                                                 Theme.of(context).primaryColor),
//                                   )),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       )
//                     : Stack(
//                         children: [
//                           Container(
//                             width: size.width / 1.8,
//                             decoration: BoxDecoration(
//                               boxShadow: const [],
//                               // color: Colors.white,
//                               color: Colors.white.withOpacity(0.5),
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                             child: Padding(
//                               padding: const EdgeInsets.all(12.0),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Stack(
//                                     children: [
//                                       Padding(
//                                         padding: const EdgeInsets.only(
//                                             right: 10,
//                                             left: 1,
//                                             top: 10,
//                                             bottom: 10),
//                                         child: ClipRRect(
//                                           borderRadius:
//                                               BorderRadius.circular(8),
//                                           child: Image.network(
//                                             temple.templeThumbnailUrl ?? '',
//                                             errorBuilder: (_, __, ___) {
//                                               return SizedBox(
//                                                 height: 190.h,
//                                                 width: double.maxFinite,
//                                               );
//                                             },
//                                             fit: BoxFit.cover,
//                                             height: 190.h,
//                                             width: double.maxFinite,
//                                           ),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                   5.hGap,
//                                   Padding(
//                                     padding: const EdgeInsets.only(left: 0),
//                                     child: Text(
//                                       temple.templeName ?? '',
//                                       maxLines: 1,
//                                       style: Theme.of(context)
//                                           .extension<TextStyleThemeExtension>()
//                                           ?.bold12!
//                                           .copyWith(),
//                                     ),
//                                   ),
//                                   5.hGap,
//                                   Row(
//                                     children: [
//                                       Expanded(
//                                         child: Text(
//                                           temple.mainDeityName ?? '',
//                                           maxLines: 1,
//                                           overflow: TextOverflow.ellipsis,
//                                           style: Theme.of(context)
//                                               .extension<
//                                                   TextStyleThemeExtension>()
//                                               ?.bold14!
//                                               .copyWith(
//                                                   color: Colors.grey,
//                                                   fontSize: 13),
//                                         ),
//                                       ),
//                                       5.wGap,
//                                     ],
//                                   ),
//                                   5.hGap,
//                                   Row(
//                                     children: [
//                                       CustomSvgIcons(
//                                           icon: SvgIcons.locationIcon),
//                                       5.wGap,
//                                       Expanded(
//                                         child: Text(
//                                           temple.address ?? '',
//                                           maxLines: 1,
//                                           overflow: TextOverflow.ellipsis,
//                                           style: Theme.of(context)
//                                               .extension<
//                                                   TextStyleThemeExtension>()
//                                               ?.medium13!
//                                               .copyWith(
//                                                 color: Colors.black,
//                                               ),
//                                         ),
//                                       ),
//                                     ],
//                                   )
//                                 ],
//                               ),
//                             ),
//                           ),
//                           BlocBuilder<SevaBloc, SevaState>(
//                             builder: (context, state) {
//                               bool isFav = false;
//
//                               for (final item in favList) {
//                                 if (item.containsKey(temple.templeId)) {
//                                   isFav = item[temple.templeId] ?? false;
//                                   break;
//                                 }
//                               }
//
//                               return Positioned(
//                                   right: 25,
//                                   top: 25,
//                                   child: GestureDetector(
//                                     onTap: () {
//                                       setState(() {
//                                         for (var item in favList) {
//                                           if (item
//                                               .containsKey(temple.templeId)) {
//                                             final current =
//                                                 item[temple.templeId] ?? false;
//                                             item[temple.templeId] = !current;
//                                             break;
//                                           }
//                                         }
//                                       });
//                                       sevaBloc.add(AddTempleToFavEvent(
//                                           temple.templeId.toString()));
//                                     },
//                                     child: isFavLoading
//                                         ? const CircularProgressIndicator()
//                                         : SizedBox(
//                                             // color: Colors.red,
//                                             height: 40,
//                                             width: 40,
//                                             child: CustomSvgIcons(
//                                               icon: isFav
//                                                   ? SvgIcons.heartIcon
//                                                   : SvgIcons.calendar2,
//                                               color: Colors.white,
//                                             ),
//                                           ),
//                                   ));
//                             },
//                           )
//                         ],
//                       ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
class _TempleExploreWidgetState extends State<TempleExploreWidget> {
  late SevaBloc sevaBloc;
  bool isFavLoading = false;
  bool firstFavLoading = true;
  num? loadingTempleId;

  Map<num, bool> favMap = {};
  TempleExploreModel? exploreTemples;

  @override
  void initState() {
    super.initState();
    sevaBloc = SevaBlocSingleton.instance.value
      ..add(GetAllExploreTempleEvent());

    // Initialize favMap from widget.temples
    // for (var temple in widget.temples) {
    //   if (temple.templeId != null) {
    //     favMap[temple.templeId!] = temple.favourite ?? false;
    //   }
    // }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return BlocProvider.value(
      value: sevaBloc,
      // create: (context) => sevaBloc,
      child: BlocListener<SevaBloc, SevaState>(
        listener: (context, state) {
          if (state is ExploreTempleDataFetchedState) {
            setState(() {
              firstFavLoading = false;
              exploreTemples = state.templeExplores;
              for (var temple in exploreTemples!.content) {
                if (temple.templeId != null) {
                  favMap[temple.templeId!] = temple.favourite ?? false;
                }
              }
            });
          }
          if (state is FavLoading) {
            isFavLoading = true;
          } else if (state is TempleAddedFavState) {
            isFavLoading = false;
            if (!state.isAdded) {
              setState(() {
                final current = favMap[state.id] ?? false;
                favMap[state.id] = !current;
              });
            }
          }
        },
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: widget.temples.length > 5 ? 5 : widget.temples.length,
          shrinkWrap: true,
          itemBuilder: (BuildContext context, int index) {
            final temple = widget.temples[index];
            final isFav = favMap[temple.templeId] ?? false;

            return GestureDetector(
              onTap: () => !AuthService.isLoggedIn
                  ? showLoginPromptDialog(context)
                  : context.push(
                      Routes.singleExploreTempleScreen,
                      extra: temple,
                    ),
              child: Padding(
                padding: EdgeInsets.only(right: 5.w),
                child: index > 3
                    ? GestureDetector(
                        onTap: () {
                          context
                              .push(
                                Routes.allExploreTempleScreen,
                                extra: ExploreTempleById(id: null, type: null),
                              )
                              .then(
                                (value) =>
                                    sevaBloc.add(GetAllExploreTempleEvent()),
                              );
                        },
                    child: Card(
                      child: Stack(
                        children: [
                            Container(
                              width: size.width / 2.6,
                              child: Padding(
                                padding: EdgeInsets.all(8.w),
                                child: Center(
                                  child: Text(
                                    "See More All Temples Offering Seva's",
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context)
                                        .extension<TextStyleThemeExtension>()
                                        ?.bold16!
                                        .copyWith(
                                      color: Theme.of(context).primaryColor,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    )

                )
                    : Stack(
                        children: [
                          Card(
                            child: Container(
                              width: size.width / 2.5,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(7.w),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Stack(
                                      children: [
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 1.w, vertical: 8.h),
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(8),
                                            child: Image.network(
                                              temple.templeThumbnailUrl ?? '',
                                              fit: BoxFit.cover,
                                              height: 150.h,
                                              width: double.maxFinite,
                                              // loadingBuilder: (context, child, loadingProgress) {
                                              //   if (loadingProgress == null) return child;
                                              //   return Container(
                                              //     height: 150.h,
                                              //     width: double.maxFinite,
                                              //     color: Colors.grey.shade300,
                                              //   );
                                              // },

                                              errorBuilder: (_, __, ___) => Container(
                                                height: 150.h,
                                                width: double.maxFinite,
                                                color: Colors.grey.shade300,
                                              ),
                                            ),
                                          ),

                                        ),
                                      ],
                                    ),
                                    5.hGap,
                                    Text(
                                      temple.templeName ?? '',
                                      maxLines: 1,
                                      style: Theme.of(context)
                                          .extension<TextStyleThemeExtension>()
                                          ?.bold12,
                                    ),
                                    4.hGap,
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            temple.mainDeityName ?? '',
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: Theme.of(context)
                                                .extension<
                                                    TextStyleThemeExtension>()
                                                ?.bold14!
                                                .copyWith(
                                                  color: Colors.grey,
                                                  fontSize: 13,
                                                ),
                                          ),
                                        ),
                                        5.wGap,
                                      ],
                                    ),
                                    5.hGap,
                                    Row(
                                      children: [
                                        CustomSvgIcons(
                                          icon: SvgIcons.locationIcon,
                                          height: 16.w,
                                        ),
                                        2.wGap,
                                        Expanded(
                                          child: Text(
                                            temple.address ?? '',
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: Theme.of(context)
                                                .extension<
                                                    TextStyleThemeExtension>()
                                                ?.medium12!
                                                .copyWith(color: Colors.black),
                                          ),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                          // Favorite button (top-right)
                          BlocBuilder<SevaBloc, SevaState>(
                            builder: (context, state) {
                              return Positioned(
                                right: 13.w,
                                top: 20.w,
                                // right: firstFavLoading ||
                                //         isFavLoading &&
                                //             loadingTempleId == temple.templeId
                                //     ? 45
                                //     : 25,
                                // top: firstFavLoading ||
                                //         isFavLoading &&
                                //             loadingTempleId == temple.templeId
                                //     ? 35
                                //     : 25,
                                child: GestureDetector(
                                  onTap: !AuthService.isLoggedIn
                                      ? () {
                                          showLoginPromptDialog(context);
                                        }
                                      : () {
                                          setState(() {
                                            loadingTempleId = temple.templeId;

                                            final current =
                                                favMap[temple.templeId] ??
                                                    false;
                                            favMap[temple.templeId!] = !current;
                                          });

                                          sevaBloc.add(
                                            AddTempleToFavEvent(
                                                temple.templeId.toString()),
                                          );
                                        },
                                  child:
                                      // firstFavLoading ||
                                      //         isFavLoading &&
                                      //             loadingTempleId == temple.templeId
                                      //     ? const SizedBox(
                                      //         height: 10,
                                      //         width: 10,
                                      //         child: CircularProgressIndicator(),
                                      //       )
                                      //     :
                                      SizedBox(
                                    height: 40,
                                    width: 40,
                                    child: CustomSvgIcons(
                                      icon: isFav
                                          ? SvgIcons.favFilledIcon
                                          : SvgIcons.heartIcon,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
              ),
            );
          },
        ),
      ),
    );
  }
}
