import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/astro/data/models/astro_panchang_model.dart';
import 'package:daiv/module/astro/presentation/bloc/astro_state.dart';
import 'package:daiv/module/astro/presentation/widgets/panchang_text_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/network/network_service.dart';
import '../../../../utils/constants/assets_path.dart';
import '../../../../utils/constants/routes_name.dart';
import '../../domain/astro_repository_impl.dart';
import '../bloc/astro_bloc.dart';
import '../bloc/astro_event.dart';
import 'calender_widget.dart';

class PanchangWidget extends StatefulWidget {
  PanchangWidget({super.key, this.panchangData});

  final AstroPanchang? panchangData;

  @override
  State<PanchangWidget> createState() => _PanchangWidgetState();
}

class _PanchangWidgetState extends State<PanchangWidget> {
  late AstroBloc _astroBloc;

  @override
  void initState() {
    String selectedDate = DateFormat('yyyy-MM-dd').format(DateTime.now());
    final astroRepository = AstroRepositoryImpl(NetworkService());

    _astroBloc = AstroBloc(astroRepository: astroRepository)
      ..add(FetchAstroCalendarEvent(selectedDate));

    super.initState();
  }

  bool isLoading = true;

  @override
  Widget build(BuildContext context) {
    final currentDate = DateFormat('dd').format(DateTime.now()); // e.g. '28'

    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;
    double screenWidth = MediaQuery.of(context).size.width;

    return CustomScaffold(
      appBar: CustomAppBar(
        backGroundColor: Colors.white,
        title: "Panchanga",
        notificationIcon: true,
        addNewAction: [
          20.wGap,
          Padding(
            padding: EdgeInsets.only(right: 15.w),
            child: Stack(
              children: [
                CustomSvgIcons(
                  icon: SvgIcons.calendar2,
                ),
                Positioned(
                  bottom: 3,
                  left: 0,
                  right: 0,
                  child: GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        shape: const RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.vertical(top: Radius.circular(16)),
                        ),
                        isScrollControlled: true,
                        // Optional: use if calendar needs full height
                        builder: (context) {
                          return Padding(
                            padding: const EdgeInsets.only(
                                // bottom: MediaQuery.of(context).viewInsets.bottom,
                                ),
                            child: CalenderWidget(
                              panchangData: widget.panchangData,
                            ),
                          );
                        },
                      );
                    },
                    child: Center(
                      child: Text(
                        currentDate,
                        style: const TextStyle(
                          fontSize: 8,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: widget.panchangData == null
          ? const Center(
              child: Text("No Data Found"),
            )
          : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Row(
                    //   children: [
                    //     TextWidget(
                    //       textContent: appLocalization.today,
                    //       tStyle: theme
                    //           .extension<TextStyleThemeExtension>()!
                    //           .bold18!
                    //           .copyWith(
                    //             color: Colors.black,
                    //           ),
                    //       maxLines: 3,
                    //       tAlign: TextAlign.left,
                    //       overFlow: TextOverflow.ellipsis,
                    //     ),
                    //   ],
                    // ),
                    // PanchangText(
                    //   textExtractor: (panchang) => panchang.date,
                    //   style: style.regular14,
                    //   defaultMessage: "",
                    // ),
                    BlocProvider(
                      create: (context) => _astroBloc,
                      child: BlocBuilder<AstroBloc, AstroState>(
                        builder: (context, state) {
                          print("......ajmalv2........$state");
                          if (state is AstroLoadingState) {
                            return SizedBox(
                              height: 230.h,
                              child: const Center(
                                child: CircularProgressIndicator(),
                              ),
                            );
                          }
                          if (state is AstroCalendarLoadedState) {
                            final contentList = state.calendar.content;

                            DateTime currentDate = DateTime.now();
                            return contentList.isNotEmpty
                                ? SizedBox(
                                    height: 250.h,
                                    child: ListView.builder(
                                      //   physics: NeverScrollableScrollPhysics(),
                                      itemCount: contentList.length,
                                      itemBuilder: (context, index) {
                                        final event = contentList[index];
                                        final currentDate = DateFormat('dd')
                                            .format(
                                                DateTime.now()); // e.g. '28'

                                        DateTime date = DateTime.parse(
                                                event.date)
                                            .toLocal(); // Convert to local time
                                        return Card(
                                          child: Padding(
                                            padding: EdgeInsets.all(12.w),
                                            child: SizedBox(
                                              width: double.infinity,
                                              child: Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Container(
                                                    width: 100.w,
                                                    height: 90.h,
                                                    decoration: BoxDecoration(
                                                      image:
                                                          const DecorationImage(
                                                              image: AssetImage(
                                                                AssetsPath
                                                                    .calenderBg,
                                                              ),
                                                              fit: BoxFit.fill),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10),
                                                    ),
                                                    alignment: Alignment.center,
                                                    child: Column(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: [
                                                        // CustomSvgIcons(
                                                        //   icon: SvgIcons
                                                        //       .calendar2,
                                                        //   color: Colors.white,
                                                        // ),

                                                        Padding(
                                                          padding:
                                                              EdgeInsets.only(
                                                                  right: 0.w),
                                                          child: Stack(
                                                            children: [
                                                              CustomSvgIcons(
                                                                icon: SvgIcons
                                                                    .calendar2,
                                                                color: Colors
                                                                    .white,
                                                              ),
                                                              Positioned(
                                                                bottom: 3,
                                                                left: 0,
                                                                right: 0,
                                                                child: Center(
                                                                  child: Text(
                                                                    currentDate,
                                                                    style:
                                                                        const TextStyle(
                                                                      fontSize:
                                                                          8,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                      color: Colors
                                                                          .white,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),

                                                        5.hGap,
                                                        Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .center,
                                                          children: [
                                                            Text(
                                                              DateFormat('d')
                                                                  .format(date),
                                                              style: const TextStyle(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  fontSize: 18,
                                                                  color: Colors
                                                                      .white),
                                                            ),
                                                            const SizedBox(
                                                                width: 5),
                                                            Text(
                                                              DateFormat('MMM')
                                                                  .format(date),
                                                              style: const TextStyle(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  fontSize: 18,
                                                                  color: Colors
                                                                      .white),
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  SizedBox(width: 5),
                                                  // Event details section
                                                  Expanded(
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              bottom: 8.0),
                                                      child: Container(
                                                        // height: 93,
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(14),
                                                          color: Colors.white,
                                                        ),
                                                        padding:
                                                            const EdgeInsets
                                                                .all(10),
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            // Event Name
                                                            Text(
                                                              event.eventName ??
                                                                  "No event name",
                                                              style:
                                                                  const TextStyle(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                fontSize: 16,
                                                              ),
                                                            ),
                                                            const SizedBox(
                                                                height: 10),
                                                            // Add spacing
                                                            // Event Description
                                                            Text(
                                                              event.description ??
                                                                  "No description available",
                                                              style:
                                                                  const TextStyle(
                                                                      fontSize:
                                                                          12),
                                                              maxLines: 2,
                                                              overflow: TextOverflow
                                                                  .ellipsis, // Limit text overflow
                                                            ),
                                                            // SizedBox(height: 10),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  )
                                : SizedBox(
                                    height: 95.h,
                                  );
                          } else {
                            return const Center(
                                child: SizedBox(
                              height: 10,
                            ));
                          }
                        },
                      ),
                    ),
                    10.hGap,
                    Card(
                      elevation: 1,
                      child: Container(
                        width: double.maxFinite,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          // image: const DecorationImage(
                          //     image: AssetImage(
                          //       AssetsPath.punchanBg,
                          //     ),
                          //     fit: BoxFit.fill),

                          borderRadius: BorderRadius.circular(14),
                          color: Colors.white,
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    appLocalization.tithi,
                                    style: style.bold14?.copyWith(),
                                  ),
                                ),
                                const Text('-'),
                                10.wGap,
                                Expanded(
                                  child: Text(
                                    widget.panchangData!.tithi ?? "",
                                    style: style.regular14lightGrey!.copyWith(
                                        color: const Color(0xff67687C)),
                                  ),
                                ),
                              ],
                            ),
                            10.hGap,
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    appLocalization.nakshathra,
                                    style: style.bold14?.copyWith(),
                                  ),
                                ),
                                const Text('-'),
                                10.wGap,
                                Expanded(
                                  child: Text(
                                    widget.panchangData!.nakshatra ?? "",
                                    style: style.regular14lightGrey!.copyWith(
                                        color: const Color(0xff67687C)),
                                  ),
                                ),
                              ],
                            ),
                            10.hGap,
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    appLocalization.paksha,
                                    style: style.bold14?.copyWith(),
                                  ),
                                ),
                                const Text('-'),
                                10.wGap,
                                Expanded(
                                  child: Text(
                                    widget.panchangData!.paksha ?? "",
                                    style: style.regular14lightGrey!.copyWith(
                                        color: const Color(0xff67687C)),
                                  ),
                                ),
                              ],
                            ),
                            10.hGap,
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    appLocalization.karma,
                                    style: style.bold14?.copyWith(),
                                  ),
                                ),
                                const Text('-'),
                                10.wGap,
                                Expanded(
                                  child: Text(
                                    widget.panchangData!.karma ?? "",
                                    style: style.regular14lightGrey!.copyWith(
                                        color: const Color(0xff67687C)),
                                  ),
                                ),
                              ],
                            ),
                            10.hGap,
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    appLocalization.yoga,
                                    style: style.bold14?.copyWith(),
                                  ),
                                ),
                                const Text('-'),
                                10.wGap,
                                Expanded(
                                  child: Text(
                                    widget.panchangData!.yoga ?? "",
                                    style: style.regular14lightGrey!.copyWith(
                                        color: const Color(0xff67687C)),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    10.hGap,
                    Card(
                      child: Container(
                        width: double.maxFinite,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          // image: const DecorationImage(
                          //     image: AssetImage(
                          //       AssetsPath.punchanBg,
                          //     ),
                          //     fit: BoxFit.fill),
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            // BoxShadow(
                            //   color: const Color(0xFF000000).withOpacity(0.14),
                            //   blurRadius: 3,
                            //   spreadRadius: 1,
                            //   offset: const Offset(0, 5),
                            // ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Sun Time Calculation",
                              // appLocalization.sunPosition,
                              style: style.bold14,
                            ),
                            10.hGap,
                            Row(
                              children: [
                                Expanded(
                                  child: Card(
                                    elevation: 2,
                                    child: Container(
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        // image: const DecorationImage(
                                        //     image: AssetImage(
                                        //       AssetsPath.punchanBg,
                                        //     ),
                                        //     fit: BoxFit.fill),
                                        borderRadius: BorderRadius.circular(14),
                                        color: Colors.white,
                                        boxShadow: [
                                          // BoxShadow(
                                          //   color:
                                          //       const Color(0xFF000000).withOpacity(0.14),
                                          //   blurRadius: 3,
                                          //   spreadRadius: 1,
                                          //   offset: const Offset(0, 5),
                                          // ),
                                        ],
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Card(
                                            child: Container(
                                              decoration: const BoxDecoration(
                                                  // image: DecorationImage(
                                                  //     image: AssetImage(
                                                  //       AssetsPath.punchanBg,
                                                  //     ),
                                                  //     fit: BoxFit.fill),
                                                  color: Colors.white,
                                                  shape: BoxShape.circle),
                                              child: CustomSvgIcons(
                                                icon: SvgIcons.sunriseIcon,
                                                height: 30,
                                              ),
                                            ),
                                          ),
                                          7.hGap,
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                widget.panchangData!.sunPosition
                                                        .start ??
                                                    "",
                                                style: style.bold14,
                                              ),
                                              5.hGap,
                                              TextWidget(
                                                textContent:
                                                    "(${appLocalization.sunRise})",
                                                tStyle: theme
                                                    .extension<
                                                        TextStyleThemeExtension>()!
                                                    .bold10!
                                                    .copyWith(
                                                      color: Colors.black,
                                                    ),
                                                maxLines: 2,
                                                tAlign: TextAlign.left,
                                                overFlow: TextOverflow.ellipsis,
                                              ),
                                            ],
                                          ),
                                          10.hGap,
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                10.wGap,
                                Expanded(
                                  child: Card(
                                    elevation: 2,
                                    child: Container(
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        // image: const DecorationImage(
                                        //     image: AssetImage(
                                        //       AssetsPath.punchanBg,
                                        //     ),
                                        //     fit: BoxFit.fill),
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          7.hGap,
                                          Container(
                                            decoration:
                                                BoxDecoration(boxShadow: [
                                              // BoxShadow(
                                              //   color: const Color(0xFF000000)
                                              //       .withOpacity(0.14),
                                              //   blurRadius: 3,
                                              //   spreadRadius: 1,
                                              //   offset: const Offset(0, 5),
                                              // ),
                                            ], shape: BoxShape.circle),
                                            child: CustomSvgIcons(
                                              icon: SvgIcons.sunsetIcon,
                                              height: 30,
                                            ),
                                          ),
                                          7.hGap,
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                widget.panchangData!.sunPosition
                                                        .end ??
                                                    "",
                                                style: style.bold14,
                                              ),
                                              5.hGap,
                                              TextWidget(
                                                textContent:
                                                    "(${appLocalization.sunSet})",
                                                tStyle: theme
                                                    .extension<
                                                        TextStyleThemeExtension>()!
                                                    .bold10!
                                                    .copyWith(
                                                      color: Colors.black,
                                                    ),
                                                maxLines: 2,
                                                tAlign: TextAlign.left,
                                                overFlow: TextOverflow.ellipsis,
                                              ),
                                              10.hGap,
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    10.hGap,
                    // Container(
                    //   width: double.maxFinite,
                    //   padding: const EdgeInsets.all(10),
                    //   decoration: BoxDecoration(
                    //     borderRadius: BorderRadius.circular(14),
                    //     color: Colors.white,
                    //     boxShadow: [
                    //       BoxShadow(
                    //         color: const Color(0xFF000000).withOpacity(0.14),
                    //         blurRadius: 3,
                    //         spreadRadius: 1,
                    //         offset: const Offset(0, 5),
                    //       ),
                    //     ],
                    //   ),
                    //   child: Column(
                    //     crossAxisAlignment: CrossAxisAlignment.start,
                    //     children: [
                    //       Text(
                    //         appLocalization.moonSet,
                    //         style: style.bold16,
                    //       ),
                    //       10.hGap,
                    //       Row(
                    //         children: [
                    //           Expanded(
                    //             child: Container(
                    //               padding: const EdgeInsets.all(10),
                    //               decoration: BoxDecoration(
                    //                 borderRadius: BorderRadius.circular(14),
                    //                 color: Colors.white,
                    //                 boxShadow: [
                    //                   BoxShadow(
                    //                     color:
                    //                         const Color(0xFF000000).withOpacity(0.14),
                    //                     blurRadius: 3,
                    //                     spreadRadius: 1,
                    //                     offset: const Offset(0, 5),
                    //                   ),
                    //                 ],
                    //               ),
                    //               child: Column(
                    //                 crossAxisAlignment: CrossAxisAlignment.start,
                    //                 children: [
                    //                   Container(
                    //                     decoration: BoxDecoration(boxShadow: [
                    //                       BoxShadow(
                    //                         color: const Color(0xFF000000)
                    //                             .withOpacity(0.14),
                    //                         blurRadius: 3,
                    //                         spreadRadius: 1,
                    //                         offset: const Offset(0, 5),
                    //                       ),
                    //                     ], shape: BoxShape.circle),
                    //                     child: CustomSvgIcons(
                    //                       icon: SvgIcons.moonriseIcon,
                    //                       height: 30,
                    //                     ),
                    //                   ),
                    //                   7.hGap,
                    //                   Row(
                    //                     children: [
                    //                       PanchangText(
                    //                         textExtractor: (panchang) =>
                    //                             panchang.moonPosition.start,
                    //                         style: style.bold14,
                    //                         defaultMessage: "",
                    //                       ),
                    //                       TextWidget(
                    //                         textContent:
                    //                             "(${appLocalization.moonRise})",
                    //                         tStyle: theme
                    //                             .extension<TextStyleThemeExtension>()!
                    //                             .bold10!
                    //                             .copyWith(
                    //                               color: Colors.black,
                    //                             ),
                    //                         maxLines: 2,
                    //                         tAlign: TextAlign.left,
                    //                         overFlow: TextOverflow.ellipsis,
                    //                       ),
                    //                     ],
                    //                   )
                    //                 ],
                    //               ),
                    //             ),
                    //           ),
                    //           10.wGap,
                    //           Expanded(
                    //             child: Container(
                    //               padding: const EdgeInsets.all(10),
                    //               decoration: BoxDecoration(
                    //                 borderRadius: BorderRadius.circular(14),
                    //                 color: Colors.white,
                    //                 boxShadow: [
                    //                   BoxShadow(
                    //                     color:
                    //                         const Color(0xFF000000).withOpacity(0.14),
                    //                     blurRadius: 3,
                    //                     spreadRadius: 1,
                    //                     offset: const Offset(0, 5),
                    //                   ),
                    //                 ],
                    //               ),
                    //               child: Column(
                    //                 crossAxisAlignment: CrossAxisAlignment.start,
                    //                 children: [
                    //                   Container(
                    //                     decoration: BoxDecoration(boxShadow: [
                    //                       BoxShadow(
                    //                         color: const Color(0xFF000000)
                    //                             .withOpacity(0.14),
                    //                         blurRadius: 3,
                    //                         spreadRadius: 1,
                    //                         offset: const Offset(0, 5),
                    //                       ),
                    //                     ], shape: BoxShape.circle),
                    //                     child: CustomSvgIcons(
                    //                       icon: SvgIcons.moonsetIcon,
                    //                       height: 30,
                    //                     ),
                    //                   ),
                    //                   7.hGap,
                    //                   Row(
                    //                     children: [
                    //                       PanchangText(
                    //                         textExtractor: (panchang) =>
                    //                             panchang.moonPosition.end,
                    //                         style: style.bold14,
                    //                         defaultMessage: "",
                    //                       ),
                    //
                    //                       TextWidget(
                    //                         textContent: "(${appLocalization.moonSet})",
                    //                         tStyle: theme
                    //                             .extension<TextStyleThemeExtension>()!
                    //                             .bold10!
                    //                             .copyWith(
                    //                               color: Colors.black,
                    //                             ),
                    //                         maxLines: 2,
                    //                         tAlign: TextAlign.left,
                    //                         overFlow: TextOverflow.ellipsis,
                    //                       ),
                    //
                    //                       // Text(
                    //                       //   '(${appLocalization.moonSet})',
                    //                       //   style: style.bold14,
                    //                       // ),
                    //                     ],
                    //                   )
                    //                 ],
                    //               ),
                    //             ),
                    //           ),
                    //         ],
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    // 10.hGap,
                    Card(
                      child: Container(
                        width: double.maxFinite,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              const Color(0xFF63FF14).withOpacity(0.05),
                              const Color(0xFFFFFFFF).withOpacity(0.2),
                            ],
                          ),
                          boxShadow: [
                            // BoxShadow(
                            //   color: const Color(0xFF000000).withOpacity(0.14),
                            //   blurRadius: 3,
                            //   spreadRadius: 1,
                            //   offset: const Offset(0, 5),
                            // ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              appLocalization.auspiciousTiming,
                              style: style.bold16,
                            ),
                            10.hGap,
                            Row(
                              children: [
                                Expanded(
                                  child: Card(
                                    elevation: 2,
                                    child: Container(
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        // image: const DecorationImage(
                                        //     image: AssetImage(AssetsPath.punchanBg),
                                        //     fit: BoxFit.fill),
                                        borderRadius: BorderRadius.circular(14),
                                        color: Colors.white,
                                      ),
                                      child: Column(
                                        children: [
                                          Text(
                                            appLocalization.amrithKaal,
                                            style: style.bold14,
                                          ),
                                          7.hGap,
                                          // PanchangText(
                                          //   textExtractor: (panchang) =>
                                          //       "${panchang.amritKaal?.start}",
                                          //   style: style.medium11,
                                          //   defaultMessage: "",
                                          // ),
                                          Text(
                                            widget.panchangData!.amritKaal!
                                                    .start ??
                                                "",
                                            style: style.medium11,
                                          ),
                                          4.hGap,
                                          Text(
                                            appLocalization.to,
                                            style: style.medium11,
                                          ),
                                          4.hGap,
                                          Text(
                                            widget.panchangData!.amritKaal!
                                                    .end ??
                                                "",
                                            style: style.medium11,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                10.wGap,
                                Expanded(
                                  child: Card(
                                    elevation: 2,
                                    child: Container(
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        // image: const DecorationImage(
                                        //     image: AssetImage(AssetsPath.punchanBg),
                                        //     fit: BoxFit.fill),
                                        borderRadius: BorderRadius.circular(14),
                                        color: Colors.white,
                                      ),
                                      child: Column(
                                        children: [
                                          Text(
                                            appLocalization.bhramaMuhurat,
                                            style: style.bold14,
                                          ),
                                          7.hGap,
                                          Text(
                                            widget.panchangData!
                                                    .brahmaMuhurta?['start'] ??
                                                "",
                                            style: style.medium11,
                                          ),
                                          4.hGap,
                                          Text(
                                            appLocalization.to,
                                            style: style.medium11,
                                          ),
                                          4.hGap,
                                          Text(
                                            widget.panchangData!
                                                    .brahmaMuhurta?['end'] ??
                                                "",
                                            style: style.medium11,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    10.hGap,
                    Card(
                      child: Container(
                        width: double.maxFinite,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          // image: DecorationImage(
                          //     image: AssetImage(AssetsPath.punchanBg),
                          //     fit: BoxFit.fill)
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              const Color(0xFFFF0D0D).withOpacity(0.2),
                              const Color(0xFFFFFFFF).withOpacity(0.2),
                            ],
                          ),
                          // boxShadow: [
                          //   BoxShadow(
                          //     color: const Color(0xFF000000).withOpacity(0.14),
                          //     blurRadius: 3,
                          //     spreadRadius: 1,
                          //     offset: const Offset(0, 5),
                          //   ),
                          // ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              appLocalization.inauspiciousTiming,
                              style: style.bold16,
                            ),
                            10.hGap,
                            Row(
                              children: [
                                Expanded(
                                  child: Card(
                                    child: Container(
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(14),
                                        color: Colors.white,
                                        // image: DecorationImage(
                                        //     image: AssetImage(AssetsPath.punchanBg),
                                        //     fit: BoxFit.fill),
                                      ),
                                      child: Column(
                                        children: [
                                          Text(
                                            appLocalization.gulikaKaal,
                                            style: style.bold14,
                                          ),
                                          7.hGap,
                                          Text(
                                            () {
                                              final timeRange = widget
                                                  .panchangData!.gulikaKaal;
                                              if (timeRange.contains(" to ")) {
                                                final parts =
                                                    timeRange.split(" to ");
                                                return "${parts[0]}\n     To \n${parts[1]}";
                                              }
                                              return timeRange; // Fallback
                                            }(),
                                            style: style.medium11,
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                10.wGap,
                                Expanded(
                                  child: Card(
                                    child: Container(
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        // image: DecorationImage(
                                        //     image: AssetImage(AssetsPath.punchanBg),
                                        //     fit: BoxFit.fill),
                                        borderRadius: BorderRadius.circular(14),
                                        color: Colors.white,
                                      ),
                                      child: Column(
                                        children: [
                                          Text(
                                            appLocalization.rahuKaal,
                                            style: style.bold14,
                                          ),
                                          7.hGap,
                                          Text(
                                            () {
                                              final timeRange =
                                                  widget.panchangData!.rahuKaal;
                                              if (timeRange.contains(" to ")) {
                                                final parts =
                                                    timeRange.split(" to ");
                                                return "${parts[0]}\n     To \n${parts[1]}";
                                              }
                                              return timeRange; // Fallback
                                            }(),
                                            style: style.medium11,
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    10.hGap,
                  ],
                ),
              ),
            ),
    );
  }
}
