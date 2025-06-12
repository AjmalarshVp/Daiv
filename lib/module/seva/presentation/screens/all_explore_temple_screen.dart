import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:daiv/core/network/auth_service.dart';
import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:daiv/module/seva/data/explore_temple_model.dart';
import 'package:daiv/module/seva/domain/seva_repository_impl.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/login_prompt_dialog.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../config/ui_themes/style/text_style_theme_extension.dart';

class AllExploreTempleScreen extends StatefulWidget {
  const AllExploreTempleScreen({super.key, required this.templeExploreData});

  final TempleExploreModel? templeExploreData;

  @override
  State<AllExploreTempleScreen> createState() => _AllExploreTempleScreenState();
}

class _AllExploreTempleScreenState extends State<AllExploreTempleScreen> {
  List<bool> likedList = [];
  TempleExploreModel? exploreTemples;
  Map<num, bool> favMap = {};
  bool isFavLoading = false;
  num? loadingTempleId;
  late SevaBloc sevaBloc;

  @override
  void initState() {
    super.initState();
    sevaBloc = SevaBlocSingleton.instance.value
      ..add(GetAllExploreTempleEvent());
    // for (var i in widget.templeExploreData!.content) {
    //   likedList.add(i.favourite ?? false);
    // }
  }

  bool firstFavLoading = true;

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    return BlocProvider.value(
      value: sevaBloc,
      // create: (context) => sevaBloc,
      child: BlocListener<SevaBloc, SevaState>(
        listener: (context, state) {
          if (state is ExploreTempleDataFetchedState) {
            print("..........ajmal.........$state");
            firstFavLoading = false;
            exploreTemples = state.templeExplores;

            for (var i in exploreTemples!.content) {
              likedList.add(i.favourite ?? false);
            }
            for (var temple in exploreTemples!.content) {
              if (temple.templeId != null) {
                favMap[temple.templeId!] = temple.favourite ?? false;
              }
            }
            firstFavLoading = false;
          }
        },
        child: CustomScaffold(
          appBar: CustomAppBar(
            title: appLocalization.exploreTemple,
            leadingWidget: BackButton(
              onPressed: () {
                sevaBloc.add(GetAllExploreTempleEvent());
                context.pop();
              },
            ),
          ),
          body: SafeArea(
            child: Stack(
              children: [
                ListView.builder(
                  padding:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                  itemCount: widget.templeExploreData?.content.length,
                  itemBuilder: (context, index) {
                    final temple = widget.templeExploreData?.content[index];
                    return GestureDetector(
                      onTap: !AuthService.isLoggedIn
                          ? () => showLoginPromptDialog(context)
                          : () => context
                              .push(
                                Routes.singleExploreTempleScreen,
                                extra: temple,
                              )
                              .then(
                                (value) =>
                                    sevaBloc.add(GetAllExploreTempleEvent()),
                              ),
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
                                    child: Image.network(
                                      temple?.templeThumbnailUrl ?? '',
                                      width: double.infinity,
                                      height: 190,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  BlocBuilder<SevaBloc, SevaState>(
                                    builder: (context, state) {
                                      return Positioned(
                                        right: 10,
                                        top: 10,
                                        child: GestureDetector(
                                          onTap:!AuthService.isLoggedIn
                                              ?()=>  showLoginPromptDialog(context)
                                              :() {
                                            context.read<SevaBloc>().add(
                                                  AddTempleToFavEvent(
                                                    temple?.templeId
                                                            .toString() ??
                                                        "",
                                                  ),
                                                );

                                            setState(() {
                                              loadingTempleId =
                                                  temple!.templeId;

                                              final current =
                                                  favMap[temple.templeId] ??
                                                      false;
                                              favMap[temple.templeId!] =
                                                  !current;
                                              likedList[index] =
                                                  !likedList[index];
                                            });

                                            String bottomSheetText =
                                                likedList[index]
                                                    ? "Added to Favorites"
                                                    : "Removed from Favorites";

                                            String bottomSheetIcon =
                                                likedList[index]
                                                    ? SvgIcons.checkicon
                                                    : SvgIcons.cross_icon;

                                            showModalBottomSheet(
                                              context: context,
                                              isDismissible: false,
                                              shape:
                                                  const RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.vertical(
                                                  top: Radius.circular(20),
                                                ),
                                              ),
                                              builder: (context) {
                                                Future.delayed(
                                                    Duration(seconds: 2), () {
                                                  Navigator.of(context).pop();
                                                });

                                                return Container(
                                                  height: 110.h,
                                                  alignment: Alignment.center,
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      CustomSvgIcons(
                                                        icon: bottomSheetIcon,
                                                        height: 25.h,
                                                        width: 25.w,
                                                      ),
                                                      10.wGap,
                                                      Text(
                                                        bottomSheetText,
                                                        style: Theme.of(context)
                                                            .extension<
                                                                TextStyleThemeExtension>()
                                                            ?.bold18!,
                                                      ),
                                                    ],
                                                  ),
                                                );
                                              },
                                            );
                                          },
                                          child: firstFavLoading ||
                                                  isFavLoading &&
                                                      loadingTempleId ==
                                                          temple!.templeId
                                              ? const SizedBox(
                                                  height: 10,
                                                  width: 10,
                                                  child:
                                                      CircularProgressIndicator(),
                                                )
                                              : CustomSvgIcons(
                                                  icon: likedList[index]
                                                      ? SvgIcons.favFilledIcon
                                                      : SvgIcons.heartIcon,
                                                ),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    temple?.templeName ?? '',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF363B4B),
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Row(
                                    children: [
                                      Text(
                                        " ${temple?.mainDeityName}",
                                        style: const TextStyle(
                                          fontSize: 14,
                                          color: Colors.black,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      // Row(
                                      //   children: [
                                      //     CustomSvgIcons(icon: SvgIcons.starIcon),
                                      //     const SizedBox(width: 5),
                                      //     Text(
                                      //       "${temple?.rating} Ratings",
                                      //       style: TextStyle(
                                      //         fontSize: 14,
                                      //         color: Colors.grey[500],
                                      //       ),
                                      //     ),
                                      //   ],
                                      // ),
                                    ],
                                  ),
                                  const SizedBox(height: 5),
                                  Row(
                                    children: [
                                      CustomSvgIcons(
                                          icon: SvgIcons.location_icon),
                                      const SizedBox(width: 5),
                                      Expanded(
                                        child: Text(
                                          temple?.address ?? '',
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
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
        ),
      ),
    );
  }
}
