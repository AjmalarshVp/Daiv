import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:daiv/core/network/auth_service.dart';
import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:daiv/module/seva/data/models/explore_temple_model.dart';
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
import '../../../home_screen/presentation/widgets/greeting_header.dart';
import '../args/ecplore_temple_by_id.dart';

class AllExploreTempleScreen extends StatefulWidget {
  const AllExploreTempleScreen({
    super.key,
    this.templeExploreData,
  });

  final ExploreTempleById? templeExploreData;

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
  bool isSearchBarPinned = false;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    sevaBloc = SevaBlocSingleton.instance.value
      ..add(GetAllExploreTempleEvent(
          id: widget.templeExploreData?.id ?? null,
          type: widget.templeExploreData?.type ?? null,
          diety: widget.templeExploreData?.diety ?? null));

    _scrollController.addListener(() {
      if (_scrollController.offset > 60 && !isSearchBarPinned) {
        setState(() => isSearchBarPinned = true);
      } else if (_scrollController.offset <= 60 && isSearchBarPinned) {
        setState(() => isSearchBarPinned = false);
      }
    });
  }

  bool firstFavLoading = true;

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return BlocProvider.value(
      value: sevaBloc,
      child: BlocListener<SevaBloc, SevaState>(
        listener: (context, state) {
          if (state is ExploreTempleDataFetchedState) {
            firstFavLoading = false;
            exploreTemples =
                state.templeExplores; // Assign the fetched data here

            // Clear previous data before re-populating to avoid duplicates or stale data
            likedList.clear();
            favMap.clear();

            for (var i in exploreTemples!.content) {
              likedList.add(i.favourite ?? false);
            }
            for (var temple in exploreTemples!.content) {
              if (temple.templeId != null) {
                favMap[temple.templeId!] = temple.favourite ?? false;
              }
            }
            firstFavLoading = false;
            // Trigger a rebuild to display the fetched data
            setState(() {});
          }
        },
        child: CustomScaffold(
          appBar: CustomAppBar(
            title: appLocalization.exploreTemple,
            titleStyle: style.bold16?.copyWith(
              fontFamily: "CabinetGrotesk",
              fontWeight: FontWeight.w500,
            ),
            leadingWidget: BackButton(
              onPressed: () {
                sevaBloc.add(GetAllExploreTempleEvent());
                context.pop();
              },
            ),
            notificationIcon: true,
            cartIcon: true,
          ),
          body: PopScope(
            canPop: false,
            onPopInvokedWithResult: (r, v) {
              sevaBloc.add(GetAllExploreTempleEvent());
              context.pop();
            },
            child: SafeArea(
              child: CustomScrollView(
                controller: _scrollController,
                // Assign the scroll controller here
                slivers: [
                  SliverPersistentHeader(
                    pinned: true,
                    delegate: SearchBarDelegate(isPinned: isSearchBarPinned),
                  ),
                  // Conditionally render the ListView.builder based on whether data is available
                  exploreTemples == null || exploreTemples!.content.isEmpty
                      ? const SliverFillRemaining(
                          child: Center(
                              child:
                                  CircularProgressIndicator()), // Or a message like "No temples found"
                        )
                      : SliverToBoxAdapter(
                          child: ListView.builder(
                            // Set shrinkWrap and physics to allow it to be nested in CustomScrollView
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            padding: const EdgeInsets.all(16),
                            itemCount: exploreTemples!.content.length,
                            // Use exploreTemples here
                            itemBuilder: (context, index) {
                              final temple = exploreTemples!
                                  .content[index]; // Use exploreTemples here
                              return GestureDetector(
                                onTap: !AuthService.isLoggedIn
                                    ? () => showLoginPromptDialog(context)
                                    : () => context
                                        .push(
                                          Routes.singleExploreTempleScreen,
                                          extra: temple,
                                        )
                                        .then(
                                          (value) => sevaBloc
                                              .add(GetAllExploreTempleEvent()),
                                        ),
                                child: Container(
                                  margin:
                                      const EdgeInsets.symmetric(vertical: 10),
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(16),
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
                                    padding: const EdgeInsets.all(12.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Stack(
                                          children: [
                                            ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              child: Image.network(
                                                temple.templeThumbnailUrl ?? '',
                                                // 'temple' is now non-null
                                                width: double.infinity,
                                                height: 190,
                                                fit: BoxFit.fill,
                                              ),
                                            ),
                                            BlocBuilder<SevaBloc, SevaState>(
                                              builder: (context, state) {
                                                return Positioned(
                                                  right: 10,
                                                  top: 10,
                                                  child: GestureDetector(
                                                    onTap: !AuthService
                                                            .isLoggedIn
                                                        ? () =>
                                                            showLoginPromptDialog(
                                                                context)
                                                        : () {
                                                            context
                                                                .read<
                                                                    SevaBloc>()
                                                                .add(
                                                                  AddTempleToFavEvent(
                                                                    temple
                                                                        .templeId
                                                                        .toString(),
                                                                  ),
                                                                );

                                                            setState(() {
                                                              loadingTempleId =
                                                                  temple
                                                                      .templeId;

                                                              final current =
                                                                  favMap[temple
                                                                          .templeId] ??
                                                                      false;
                                                              favMap[temple
                                                                      .templeId!] =
                                                                  !current;
                                                              likedList[index] =
                                                                  !likedList[
                                                                      index];
                                                            });

                                                            String
                                                                bottomSheetText =
                                                                likedList[index]
                                                                    ? "Added to Favorites"
                                                                    : "Removed from Favorites";

                                                            String
                                                                bottomSheetIcon =
                                                                likedList[index]
                                                                    ? SvgIcons
                                                                        .checkicon
                                                                    : SvgIcons
                                                                        .cross_icon;

                                                            showModalBottomSheet(
                                                              context: context,
                                                              isDismissible:
                                                                  false,
                                                              shape:
                                                                  const RoundedRectangleBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .vertical(
                                                                  top: Radius
                                                                      .circular(
                                                                          20),
                                                                ),
                                                              ),
                                                              builder:
                                                                  (context) {
                                                                Future.delayed(
                                                                    const Duration(
                                                                        seconds:
                                                                            2),
                                                                    () {
                                                                  Navigator.of(
                                                                          context)
                                                                      .pop();
                                                                });

                                                                return Container(
                                                                  height: 110.h,
                                                                  alignment:
                                                                      Alignment
                                                                          .center,
                                                                  child: Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .center,
                                                                    children: [
                                                                      CustomSvgIcons(
                                                                        icon:
                                                                            bottomSheetIcon,
                                                                        height:
                                                                            25.h,
                                                                        width:
                                                                            25.w,
                                                                      ),
                                                                      10.wGap,
                                                                      Text(
                                                                        bottomSheetText,
                                                                        style: Theme.of(context)
                                                                            .extension<TextStyleThemeExtension>()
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
                                                                    temple
                                                                        .templeId
                                                        ? const SizedBox(
                                                            height: 10,
                                                            width: 10,
                                                            child:
                                                                CircularProgressIndicator(),
                                                          )
                                                        : CustomSvgIcons(
                                                            icon: likedList[
                                                                    index]
                                                                ? SvgIcons
                                                                    .favFilledIcon
                                                                : SvgIcons
                                                                    .heartIcon,
                                                          ),
                                                  ),
                                                );
                                              },
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 10),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              temple.templeName ?? '',
                                              style: style.bold16?.copyWith(
                                                fontFamily: "CabinetGrotesk",
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                            8.hGap,
                                            Row(
                                              children: [
                                                Text(
                                                  " ${temple.mainDeityName}",
                                                  style: const TextStyle(
                                                    fontSize: 14,
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                ),
                                                const SizedBox(width: 10),
                                              ],
                                            ),
                                            8.hGap,
                                            Row(
                                              children: [
                                                CustomSvgIcons(
                                                    icon:
                                                        SvgIcons.location_icon),
                                                4.wGap,
                                                Expanded(
                                                  child: Text(
                                                    temple.address ?? '',
                                                    style: const TextStyle(
                                                      fontSize: 12,
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w400,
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
                        ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class SearchBarDelegate extends SliverPersistentHeaderDelegate {
  final bool isPinned;

  SearchBarDelegate({required this.isPinned});

  @override
  double get minExtent => 75;

  @override
  double get maxExtent => 75;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return GestureDetector(
      onTap: !AuthService.isLoggedIn
          ? () => showLoginPromptDialog(context)
          : () {
              context.push(Routes.globalSearchScreen);
            },
      child: Container(
        color: isPinned ? Colors.white : Colors.transparent,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 1),
            child: Card(
              child: GestureDetector(
                  onTap: !AuthService.isLoggedIn
                      ? () => showLoginPromptDialog(context)
                      : () {
                          context.push(Routes.globalSearchScreen);
                        },
                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    height: 60,
                    decoration: BoxDecoration(
                        color: Colors.white10,
                        borderRadius: BorderRadius.circular(10)),
                    child: Row(
                      children: [
                        15.wGap,
                        CustomSvgIcons(icon: SvgIcons.searchIcon),
                        10.wGap,
                        const Text("Search..")
                      ],
                    ),
                  )),
            ),
          ),
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) =>
      false;
}

class TempleCardWidget extends StatelessWidget {
  final SevaContent temple;
  final int index;
  final bool isFavorite;
  final num? loadingTempleId;
  final bool isFavLoading;
  final Function(int, SevaContent) onFavoriteToggle;

  const TempleCardWidget({
    super.key,
    required this.temple,
    required this.index,
    required this.isFavorite,
    required this.onFavoriteToggle,
    required this.isFavLoading,
    required this.loadingTempleId,
  });

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).extension<TextStyleThemeExtension>()!;

    return GestureDetector(
      onTap: !AuthService.isLoggedIn
          ? () => showLoginPromptDialog(context)
          : () => context
              .push(Routes.singleExploreTempleScreen, extra: temple)
              .then((_) =>
                  context.read<SevaBloc>().add(GetAllExploreTempleEvent())),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.25),
              blurRadius: 5,
              spreadRadius: 2,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    temple.templeThumbnailUrl ?? '',
                    width: double.infinity,
                    height: 190,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.error_outlined),
                  ),
                ),
              ],
            ),
            10.hGap,
            Text(
              temple.templeName ?? '',
              style: style.bold16?.copyWith(
                fontFamily: "CabinetGrotesk",
                fontWeight: FontWeight.w700,
              ),
            ),
            6.hGap,
            if (temple.mainDeityName?.isNotEmpty ?? false)
              Text(
                temple.mainDeityName ?? '',
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black87,
                  fontWeight: FontWeight.w400,
                ),
              ),
            6.hGap,
            Row(
              children: [
                CustomSvgIcons(icon: SvgIcons.location_icon),
                6.wGap,
                Expanded(
                  child: Text(
                    temple.address ?? '',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.black54,
                    ),
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: const Color(0xff020101).withOpacity(0.4),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
