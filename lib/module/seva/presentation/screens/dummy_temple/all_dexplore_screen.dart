import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:daiv/module/seva/data/explore_temple_model.dart';
import 'package:daiv/module/seva/domain/seva_repository_impl.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import 'd_single_details_screen.dart';
import 'd_temple_widget.dart';

class AllDExploreTempleScreen extends StatefulWidget {
  final TempleData templeData;
  final String language;

  const AllDExploreTempleScreen(
      {super.key, required this.templeData, required this.language});

  @override
  State<AllDExploreTempleScreen> createState() =>
      _AllDExploreTempleScreenState();
}

class _AllDExploreTempleScreenState extends State<AllDExploreTempleScreen> {
  List<bool> likedList = [];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final temples = widget.templeData.data[widget.language] ??
        widget.templeData.data['en_US'] ??
        [];
    final appLocalization = AppLocalizations.of(context)!;

    return CustomScaffold(
      appBar: CustomAppBar(
        title: appLocalization.exploreTemple,

      ),
      body: SafeArea(
        child: Stack(
          children: [
            // SizedBox(
            //   height: MediaQuery.of(context).size.height,
            //   width: MediaQuery.of(context).size.width,
            //   child: Image.asset(
            //     AssetsPath.bg,
            //     fit: BoxFit.fill,
            //   ),
            // ),
            ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
              itemCount: temples.length,
              itemBuilder: (context, index) {
                final temple = temples[index];
                return GestureDetector(
                  onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            SingleDExploreTempleScreen(temple: temples[index]),
                      )),
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.3),
                          blurRadius: 5,
                          spreadRadius: 2,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.asset(
                                  temple.images.isNotEmpty &&
                                          temple.images[0].isNotEmpty
                                      ? temple.images[0]
                                      : "assets/templeimage/Goddess Dhumavati.jpg" ??
                                          '',
                                  width: double.infinity,
                                  height: 190,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              // Positioned(
                              //   right: 10,
                              //   top: 10,
                              //   child: GestureDetector(
                              //     onTap: () {
                              //       context.read<SevaBloc>().add(
                              //             AddTempleToFavEvent(
                              //               temple?.templeId.toString() ?? "",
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
                              //           Future.delayed(Duration(seconds: 2),
                              //               () {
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
                          const SizedBox(height: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                temple?.name ?? '',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF363B4B),
                                  // color: Colors.orangeAccent
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                temple.nameOfTheMandir ?? '',
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context)
                                    .extension<TextStyleThemeExtension>()
                                    ?.bold12!,
                              )
                              // Row(
                              //   children: [
                              //     Text(
                              //       " ${temple?.mainDeityName}",
                              //       style: const TextStyle(
                              //         fontSize: 14,
                              //         color: Colors.black,
                              //       ),
                              //     ),
                              //     const SizedBox(width: 10),
                              //     // Row(
                              //     //   children: [
                              //     //     CustomSvgIcons(icon: SvgIcons.starIcon),
                              //     //     const SizedBox(width: 5),
                              //     //     Text(
                              //     //       "${temple?.rating} Ratings",
                              //     //       style: TextStyle(
                              //     //         fontSize: 14,
                              //     //         color: Colors.grey[500],
                              //     //       ),
                              //     //     ),
                              //     //   ],
                              //     // ),
                              //   ],
                              // ),
                            ],
                          ),
                        ],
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
  }
}
