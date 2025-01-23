import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/astro/presentation/widgets/panchang_text_widget.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';

class PanchangWidget extends StatefulWidget {
  const PanchangWidget({super.key});

  @override
  State<PanchangWidget> createState() => _PanchangWidgetState();
}

class _PanchangWidgetState extends State<PanchangWidget> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [


          // PanchangText(
          //   textExtractor: (panchang) => panchang.day,
          //   style: style.bold16,
          //   defaultMessage: "",
          // ),

          TextWidget(
            textContent: 'Today',
            tStyle: theme
                .extension<TextStyleThemeExtension>()!
                .bold18!
                .copyWith(
              color: Colors.black,
            ),
            maxLines: 3,
            tAlign: TextAlign.left,
            overFlow: TextOverflow.ellipsis,
          ),
          PanchangText(
            textExtractor: (panchang) => panchang.date,
            style: style.regular14,
            defaultMessage: "",
          ),
          10.hGap,
          Container(
            width: double.maxFinite,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF000000).withOpacity(0.14),
                  blurRadius: 3,
                  spreadRadius: 1,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Tithi',
                        style: style.bold14?.copyWith(
                          color: theme.primaryColor,
                        ),
                      ),
                    ),
                    const Text('-'),
                    10.wGap,
                    Expanded(
                      child: PanchangText(
                        textExtractor: (panchang) => panchang.tithi,
                        style: style.regular14lightGrey,
                        defaultMessage: "",
                      ),
                    )
                  ],
                ),
                10.hGap,
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Nakshathra',
                        style: style.bold14?.copyWith(
                          color: theme.primaryColor,
                        ),
                      ),
                    ),
                    const Text('-'),
                    10.wGap,
                    Expanded(
                        child: PanchangText(
                      textExtractor: (panchang) => panchang.nakshatra,
                      style: style.regular14lightGrey,
                      defaultMessage: "",
                    )),
                  ],
                ),
                10.hGap,
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Paksha',
                        style: style.bold14?.copyWith(
                          color: theme.primaryColor,
                        ),
                      ),
                    ),
                    const Text('-'),
                    10.wGap,
                    Expanded(
                        child: PanchangText(
                      textExtractor: (panchang) => panchang.paksha,
                      style: style.regular14lightGrey,
                      defaultMessage: "",
                    )),
                  ],
                ),
                10.hGap,
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Karma',
                        style: style.bold14?.copyWith(
                          color: theme.primaryColor,
                        ),
                      ),
                    ),
                    const Text('-'),
                    10.wGap,
                    Expanded(
                        child: PanchangText(
                      textExtractor: (panchang) => panchang.karma,
                      style: style.regular14lightGrey,
                      defaultMessage: "",
                    )),
                  ],
                ),
                10.hGap,
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Yoga',
                        style: style.bold14?.copyWith(
                          color: theme.primaryColor,
                        ),
                      ),
                    ),
                    const Text('-'),
                    10.wGap,
                    Expanded(
                        child: PanchangText(
                      textExtractor: (panchang) => panchang.yoga,
                      style: style.regular14lightGrey,
                      defaultMessage: "",
                    )),
                  ],
                ),
              ],
            ),
          ),
          10.hGap,
          Container(
            width: double.maxFinite,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF000000).withOpacity(0.14),
                  blurRadius: 3,
                  spreadRadius: 1,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Sun Position',
                  style: style.bold16,
                ),
                10.hGap,
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF000000).withOpacity(0.14),
                              blurRadius: 3,
                              spreadRadius: 1,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              decoration: BoxDecoration(boxShadow: [
                                BoxShadow(
                                  color:
                                      const Color(0xFF000000).withOpacity(0.14),
                                  blurRadius: 3,
                                  spreadRadius: 1,
                                  offset: const Offset(0, 5),
                                ),
                              ], shape: BoxShape.circle),
                              child: CustomSvgIcons(
                                icon: SvgIcons.sunriseIcon,
                                height: 30,
                              ),
                            ),
                            7.hGap,
                            Row(
                              children: [
                                PanchangText(
                                  textExtractor: (panchang) =>
                                      panchang.sunPosition.start,
                                  style: style.bold14,
                                  defaultMessage: "",
                                ),


                                Text(
                                  '(Sunrise)',
                                  style: style.bold14,
                                ),                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                    10.wGap,
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF000000).withOpacity(0.14),
                              blurRadius: 3,
                              spreadRadius: 1,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              decoration: BoxDecoration(boxShadow: [
                                BoxShadow(
                                  color:
                                      const Color(0xFF000000).withOpacity(0.14),
                                  blurRadius: 3,
                                  spreadRadius: 1,
                                  offset: const Offset(0, 5),
                                ),
                              ], shape: BoxShape.circle),
                              child: CustomSvgIcons(
                                icon: SvgIcons.sunsetIcon,
                                height: 30,
                              ),
                            ),
                            7.hGap,
                            Row(
                              children: [
                                PanchangText(
                                  textExtractor: (panchang) =>
                                      panchang.sunPosition.end,
                                  style: style.bold14,
                                  defaultMessage: "",
                                ),
                                Text(
                                  '(Sunset)',
                                  style: style.bold14,
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          10.hGap,
          Container(
            width: double.maxFinite,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF000000).withOpacity(0.14),
                  blurRadius: 3,
                  spreadRadius: 1,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Moon Position',
                  style: style.bold16,
                ),
                10.hGap,
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF000000).withOpacity(0.14),
                              blurRadius: 3,
                              spreadRadius: 1,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              decoration: BoxDecoration(boxShadow: [
                                BoxShadow(
                                  color:
                                      const Color(0xFF000000).withOpacity(0.14),
                                  blurRadius: 3,
                                  spreadRadius: 1,
                                  offset: const Offset(0, 5),
                                ),
                              ], shape: BoxShape.circle),
                              child: CustomSvgIcons(
                                icon: SvgIcons.moonriseIcon,
                                height: 30,
                              ),
                            ),
                            7.hGap,
                            Row(
                              children: [
                                PanchangText(
                                  textExtractor: (panchang) =>
                                      panchang.moonPosition.start,
                                  style: style.bold14,
                                  defaultMessage: "",
                                ),
                                Text(
                                  '(Moonrise)',
                                  style: style.bold14,
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                    10.wGap,
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF000000).withOpacity(0.14),
                              blurRadius: 3,
                              spreadRadius: 1,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              decoration: BoxDecoration(boxShadow: [
                                BoxShadow(
                                  color:
                                      const Color(0xFF000000).withOpacity(0.14),
                                  blurRadius: 3,
                                  spreadRadius: 1,
                                  offset: const Offset(0, 5),
                                ),
                              ], shape: BoxShape.circle),
                              child: CustomSvgIcons(
                                icon: SvgIcons.moonsetIcon,
                                height: 30,
                              ),
                            ),
                            7.hGap,
                            Row(
                              children: [
                                PanchangText(
                                  textExtractor: (panchang) =>
                                      panchang.moonPosition.end,
                                  style: style.bold14,
                                  defaultMessage: "",
                                ),
                                Text(
                                  '(Moonset)',
                                  style: style.bold14,
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          10.hGap,
          Container(
            width: double.maxFinite,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  const Color(0xFF63FF14).withOpacity(0.2),
                  const Color(0xFFFFFFFF).withOpacity(0.2),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF000000).withOpacity(0.14),
                  blurRadius: 3,
                  spreadRadius: 1,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Auspicious Timing',
                  style: style.bold16,
                ),
                10.hGap,
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: Colors.white,
                        ),
                        child: Column(
                          children: [
                            Text(
                              'Amrith Kaal',
                              style: style.bold14,
                            ),
                            7.hGap,
                            PanchangText(
                              textExtractor: (panchang) =>
                                  "${panchang.amritKaal?.start}",
                              style: style.medium11,
                              defaultMessage: "",
                            ),
                            4.hGap,
                            Text(
                              'To',
                              style: style.medium11,
                            ),
                            4.hGap,
                            PanchangText(
                              textExtractor: (panchang) =>
                                  "${panchang.amritKaal?.end}",
                              style: style.medium11,
                              defaultMessage: "",
                            ),
                          ],
                        ),
                      ),
                    ),
                    10.wGap,
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: Colors.white,
                        ),
                        child: Column(
                          children: [
                            Text(
                              'Bhrama Muhurat',
                              style: style.bold14,
                            ),
                            7.hGap,

                            // First PanchangText for 'start' time
                            PanchangText(
                              textExtractor: (panchang) =>
                                  "${panchang.brahmaMuhurta?['start']}",
                              style: style.medium11,
                              defaultMessage: "",
                            ),
                            4.hGap,
                            // Space between elements
                            // "To" text in between
                            Text(
                              'To',
                              style: style.medium11,
                            ),
                            4.hGap,
                            // Space between elements
                            // Second PanchangText for 'end' time
                            PanchangText(
                              textExtractor: (panchang) =>
                                  "${panchang.brahmaMuhurta?['end']}",
                              style: style.medium11,
                              defaultMessage: "",
                            ),

                            //
                            // PanchangText(
                            //   textExtractor: (panchang) {
                            //     // Assuming brahmaMuhurta is a Map or an object with start and end properties
                            //     final start = panchang.brahmaMuhurta?['start']; // or panchang.brahmaMuhurta.start
                            //     final end = panchang.brahmaMuhurta?['end']; // or panchang.brahmaMuhurta.end
                            //
                            //     // Format the start and end times as you want
                            //     return "${start} To\n${end}";
                            //   },
                            //   style: style.regular14lightGrey,
                            //   defaultMessage: "",
                            // )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          10.hGap,
          Container(
            width: double.maxFinite,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  const Color(0xFFFF0D0D).withOpacity(0.2),
                  const Color(0xFFFFFFFF).withOpacity(0.2),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF000000).withOpacity(0.14),
                  blurRadius: 3,
                  spreadRadius: 1,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Inauspicious Timing',
                  style: style.bold16,
                ),
                10.hGap,
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: Colors.white,
                        ),
                        child: Column(
                          children: [
                            Text(
                              'Gulika Kaal',
                              style: style.bold14,
                            ),
                            7.hGap,
                            PanchangText(
                              textExtractor: (panchang) {
                                final timeRange = panchang.gulikaKaal;
                                if (timeRange.contains(" to ")) {
                                  final parts = timeRange.split(" to ");
                                  return "${parts[0]}\n     To \n${parts[1]}";
                                }
                                return timeRange; // Fallback if the expected format is not found
                              },
                              style: style.medium11,
                              defaultMessage: "",
                            ),
                            ////break reponce with  /n
                            // 4.hGap,
                            // Text(
                            //   'To',
                            //   style: style
                            //       .regular14lightGrey,
                            // ),
                            // 4.hGap,
                            // PanchangText(
                            //   textExtractor: (panchang) => "${panchang.gulikaKaal}",
                            //   style: style
                            //       .regular14lightGrey,                                                        defaultMessage: "",
                            // ),
                          ],
                        ),
                      ),
                    ),
                    10.wGap,
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: Colors.white,
                        ),
                        child: Column(
                          children: [
                            Text(
                              'Rahu Kaal',
                              style: style.bold14,
                            ),
                            7.hGap,
                            PanchangText(
                              textExtractor: (panchang) {
                                final timeRange = panchang.rahuKaal;
                                if (timeRange.contains(" to ")) {
                                  final parts = timeRange.split(" to ");
                                  return "${parts[0]}\n     To \n${parts[1]}";
                                }
                                return timeRange; // Fallback if the expected format is not found
                              },
                              style: style.medium11,
                              defaultMessage: "",
                            ),
                            // Text(
                            //   'To',
                            //   style: style
                            //       .regular14lightGrey,
                            // ),
                            // 4.hGap,
                            // PanchangText(
                            //   textExtractor: (panchang) => "${panchang.rahuKaal}",
                            //   style: style
                            //       .regular14lightGrey,                                                        defaultMessage: "",
                            // ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          10.hGap,
        ],
      ),
    );
  }
}
