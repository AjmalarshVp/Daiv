import 'package:daiv/common_import.dart';
import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:daiv/module/seva/data/explore_temple_model.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'd_single_details_screen.dart';
import 'd_temple_widget.dart';

class DTempleExploreWidget extends StatefulWidget {
  final TempleData templeData;
  final String language;

  const DTempleExploreWidget({
    required this.templeData,
    required this.language,
  });

  @override
  State<DTempleExploreWidget> createState() => _DTempleExploreWidgetState();
}

class _DTempleExploreWidgetState extends State<DTempleExploreWidget> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final temples = widget.templeData.data[widget.language] ??
        widget.templeData.data['en_US'] ??
        [];

    final size = MediaQuery.of(context).size;
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: temples.length > 3 ? 3 : temples.length,
      shrinkWrap: true,
      itemBuilder: (BuildContext context, int index) {
        final temple = temples[index];
        return GestureDetector(
          onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    SingleDExploreTempleScreen(temple: temple),
              )),
          child: Padding(
            padding: EdgeInsets.only(right: 12.w),
            child: Container(
              width: size.width / 2.5,
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF000000).withOpacity(0.14),
                    blurRadius: 3,
                    spreadRadius: 1,
                    offset: const Offset(0, 5),
                  ),
                ],
                color: Colors.white,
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
                            child: Image.asset(
                              temple.images[0] ?? '',
                              errorBuilder: (_, __, ___) {
                                return SizedBox(
                                  height: 150.h,
                                  width: double.maxFinite,
                                );
                              },
                              fit: BoxFit.cover,
                              height: 150.h,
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
                        temple.name ?? '',
                        style: Theme.of(context)
                            .extension<TextStyleThemeExtension>()
                            ?.bold12!,
                      ),
                    ),
                    5.hGap,
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            temple.nameOfTheMandir ?? '',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context)
                                .extension<TextStyleThemeExtension>()
                                ?.bold14!
                                .copyWith(
                                  color: Colors.grey,
                                  fontSize: 13,
                                ),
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
                    // 5.hGap,
                    // Row(
                    //   children: [
                    //     CustomSvgIcons(icon: SvgIcons.locationIcon),
                    //     5.wGap,
                    //     // Expanded(
                    //     //   child: Text(
                    //     //     temple.address ?? '',
                    //     //     maxLines: 2,
                    //     //     overflow: TextOverflow.ellipsis,
                    //     //     style: Theme.of(context)
                    //     //         .extension<TextStyleThemeExtension>()
                    //     //         ?.medium13!
                    //     //         .copyWith(
                    //     //           color: Colors.black,
                    //     //         ),
                    //     //   ),
                    //     // ),
                    //   ],
                    // )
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
