import 'package:daiv/common_import.dart';
import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/core/network/auth_service.dart';
import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:daiv/module/seva/data/explore_temple_model.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/login_prompt_dialog.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class TempleExploreWidget extends StatefulWidget {
  TempleExploreWidget({
    super.key,
    required this.temples,
    required this.exploreTemples,
  });

  final List<Content> temples;
  TempleExploreModel? exploreTemples;

  @override
  State<TempleExploreWidget> createState() => _TempleExploreWidgetState();
}

class _TempleExploreWidgetState extends State<TempleExploreWidget> {
  List<bool> likedList = [];

  @override
  void initState() {
    super.initState();
    for (var i in widget.temples) {
      likedList.add(i.favourite ?? false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: widget.temples.length > 5 ? 5 : widget.temples.length,
      shrinkWrap: true,
      itemBuilder: (BuildContext context, int index) {
        final temple = widget.temples[index];
        return GestureDetector(
          onTap: () => !AuthService.isLoggedIn
              ? showLoginPromptDialog(context)
              : context.push(
                  Routes.singleExploreTempleScreen,
                  extra: temple,
                ),
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: index > 3
                ? GestureDetector(
                    onTap: () {
                      context.push(
                        Routes.allExploreTempleScreen,
                        extra: widget.exploreTemples,
                      );
                    },
                    child: Card(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.5),
                          boxShadow: const [
                            // BoxShadow(
                            //   color: const Color(0xFF000000).withOpacity(0.14),
                            //   // color: Colors.white,
                            //   blurRadius: 3,
                            //   spreadRadius: 1,
                            //   // offset: const Offset(0, 5),
                            // ),
                          ],
                          // color: Colors.white,
                          // color: Colors.white.withOpacity(0.75),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        width: size.width / 1.9,
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Center(
                              child: Text(
                            "See More All Temples Offering Seva's",
                            textAlign: TextAlign.center,
                            style: Theme.of(context)
                                .extension<TextStyleThemeExtension>()
                                ?.bold16!
                                .copyWith(
                                    color: Theme.of(context).primaryColor),
                          )),
                        ),
                      ),
                    ),
                  )
                : Container(
                    width: size.width / 1.8,
                    decoration: BoxDecoration(
                      boxShadow: const [
                        // BoxShadow(
                        //   color: const Color(0xFF000000).withOpacity(0.14),
                        //   // color: Colors.white,
                        //   blurRadius: 3,
                        //   spreadRadius: 1,
                        //   // offset: const Offset(0, 5),
                        // ),
                      ],
                      // color: Colors.white,
                      color: Colors.white.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Stack(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                    right: 10, left: 1, top: 10, bottom: 10),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.network(
                                    temple.templeThumbnailUrl ?? '',
                                    errorBuilder: (_, __, ___) {
                                      return SizedBox(
                                        height: 190.h,
                                        width: double.maxFinite,
                                      );
                                    },
                                    fit: BoxFit.cover,
                                    height: 190.h,
                                    width: double.maxFinite,
                                  ),
                                ),
                              ),
                              // Positioned(
                              //   top: 15,
                              //   right: 15,
                              //   child: GestureDetector(
                              //     onTap: () {
                              //       context.read<SevaBloc>().add(
                              //             AddTempleToFavEvent(
                              //               temple.templeId.toString(),
                              //             ),
                              //           );
                              //
                              //       setState(() {
                              //         likedList[index] = !likedList[index];
                              //       });
                              //
                              //       String bottomSheetText = likedList[index]
                              //           ? "Added to Favorites"
                              //           : "Removed from Favorites";
                              //
                              //       String bottomSheetIcon = likedList[index]
                              //           ? SvgIcons.checkicon
                              //           : SvgIcons.cross_icon;
                              //
                              //       showModalBottomSheet(
                              //         context: context,
                              //         isDismissible: false,
                              //         shape: const RoundedRectangleBorder(
                              //           borderRadius: BorderRadius.vertical(
                              //             top: Radius.circular(20),
                              //           ),
                              //         ),
                              //         builder: (context) {
                              //           Future.delayed(Duration(seconds: 2), () {
                              //             Navigator.of(context).pop();
                              //           });
                              //
                              //           return Container(
                              //             height: 110.h,
                              //             alignment: Alignment.center,
                              //             child: Row(
                              //               mainAxisAlignment:
                              //                   MainAxisAlignment.center,
                              //               children: [
                              //                 CustomSvgIcons(
                              //                   icon: bottomSheetIcon,
                              //                   height: 25.h,
                              //                   width: 25.w,
                              //                 ),
                              //                 10.wGap,
                              //                 Text(
                              //                   bottomSheetText,
                              //                   style: Theme.of(context)
                              //                       .extension<
                              //                           TextStyleThemeExtension>()
                              //                       ?.bold18!,
                              //                 ),
                              //               ],
                              //             ),
                              //           );
                              //         },
                              //       );
                              //     },
                              //     child: CustomSvgIcons(
                              //       icon: likedList[index]
                              //           ? SvgIcons.favFilledIcon
                              //           : SvgIcons.favIcon,
                              //     ),
                              //   ),
                              // ),
                            ],
                          ),
                          5.hGap,
                          Padding(
                            padding: const EdgeInsets.only(left: 0),
                            child: Text(
                              temple.templeName ?? '',
                              maxLines: 1,
                              style: Theme.of(context)
                                  .extension<TextStyleThemeExtension>()
                                  ?.bold12!
                                  .copyWith(),
                            ),
                          ),
                          5.hGap,
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  temple.mainDeityName ?? '',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context)
                                      .extension<TextStyleThemeExtension>()
                                      ?.bold14!
                                      .copyWith(
                                          color: Colors.grey, fontSize: 13),
                                ),
                              ),
                              5.wGap,
                              /* CustomSvgIcons(
                          icon: SvgIcons.starIcon,
                          height: 15,
                        ),
                        5.wGap,
                        Text(
                          temple.rating.toString(),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context)
                              .extension<TextStyleThemeExtension>()
                              ?.greyRegular10!
                              .copyWith(fontSize: 14),
                        ),
                        Text(
                          " Ratings",
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context)
                              .extension<TextStyleThemeExtension>()
                              ?.greyRegular10!
                              .copyWith(fontSize: 14),
                        ),*/
                            ],
                          ),
                          5.hGap,
                          Row(
                            children: [
                              CustomSvgIcons(icon: SvgIcons.locationIcon),
                              5.wGap,
                              Expanded(
                                child: Text(
                                  temple.address ?? '',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context)
                                      .extension<TextStyleThemeExtension>()
                                      ?.medium13!
                                      .copyWith(
                                        color: Colors.black,
                                      ),
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
          ),
        );
      },
    );
  }
}
