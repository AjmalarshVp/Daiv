import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/astro/presentation/widgets/panchang_text_widget.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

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
    final appLocalization = AppLocalizations.of(context)!;
    double screenWidth = MediaQuery.of(context).size.width;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              TextWidget(
                textContent: appLocalization.today,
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
            ],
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
                        appLocalization.tithi,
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
                        appLocalization.nakshathra,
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
                        appLocalization.paksha,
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
                        appLocalization.karma,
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
                        appLocalization.yoga,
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
                  appLocalization.sunPosition,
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



                                TextWidget(
                                  textContent:"(${appLocalization.sunRise})",
                                  tStyle: theme
                                      .extension<TextStyleThemeExtension>()!
                                      .bold10!
                                      .copyWith(
                                    color: Colors.black,
                                  ),
                                  maxLines: 2,
                                  tAlign: TextAlign.left,
                                  overFlow: TextOverflow.ellipsis,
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
                                TextWidget(
                                  textContent:"(${appLocalization.sunSet})",
                                  tStyle: theme
                                      .extension<TextStyleThemeExtension>()!
                                      .bold10!
                                      .copyWith(
                                    color: Colors.black,
                                  ),
                                  maxLines: 2,
                                  tAlign: TextAlign.left,
                                  overFlow: TextOverflow.ellipsis,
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
                  appLocalization.moonSet,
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
                                TextWidget(
                                  textContent:"(${appLocalization.moonRise})",
                                  tStyle: theme
                                      .extension<TextStyleThemeExtension>()!
                                      .bold10!
                                      .copyWith(
                                    color: Colors.black,
                                  ),
                                  maxLines: 2,
                                  tAlign: TextAlign.left,
                                  overFlow: TextOverflow.ellipsis,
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

                                TextWidget(
                                  textContent:"(${appLocalization.moonSet})",
                                  tStyle: theme
                                      .extension<TextStyleThemeExtension>()!
                                      .bold10!
                                      .copyWith(
                                    color: Colors.black,
                                  ),
                                  maxLines: 2,
                                  tAlign: TextAlign.left,
                                  overFlow: TextOverflow.ellipsis,
                                ),


                                // Text(
                                //   '(${appLocalization.moonSet})',
                                //   style: style.bold14,
                                // ),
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
                // Text(
                //   appLocalization.auspiciousTiming,
                //   style: style.bold16,
                // ),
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
                              appLocalization.amrithKaal,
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
                              appLocalization.to,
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
                              appLocalization.bhramaMuhurat,
                              style: style.bold14,
                            ),
                            7.hGap,
                            PanchangText(
                              textExtractor: (panchang) =>
                                  "${panchang.brahmaMuhurta?['start']}",
                              style: style.medium11,
                              defaultMessage: "",
                            ),
                            4.hGap,
                            Text(
                              appLocalization.to,
                              style: style.medium11,
                            ),
                            4.hGap,
                            PanchangText(
                              textExtractor: (panchang) =>
                                  "${panchang.brahmaMuhurta?['end']}",
                              style: style.medium11,
                              defaultMessage: "",
                            ),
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
                // Text(
                //   appLocalization.inauspiciousTiming,
                //   style: style.bold16,
                // ),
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
                              appLocalization.gulikaKaal,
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
                              appLocalization.rahuKaal,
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
                                return timeRange;
                              },
                              style: style.medium11,
                              defaultMessage: "",
                            ),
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
