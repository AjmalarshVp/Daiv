import 'package:daiv/common_import.dart';
import 'package:daiv/module/favourites/data/temple_model.dart';
import 'package:daiv/utils/common_widgets/common_border_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class TempleSeeMoreScreen extends StatefulWidget {
  const TempleSeeMoreScreen({super.key, required this.templeItem});

  final List<FavTemple> templeItem;

  @override
  State<TempleSeeMoreScreen> createState() => _TempleSeeMoreScreenState();
}

class _TempleSeeMoreScreenState extends State<TempleSeeMoreScreen> {
  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(title: appLocalization.temples),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: widget.templeItem.map((templeItem) {
                      return Padding(
                        padding: const EdgeInsets.only(
                            bottom: 16.0, right: 12, left: 12),
                        child: CustomPaint(
                          painter: GradientBorderPainter(),
                          child: Container(
                            width: double.infinity,
                            height: 298,
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Stack(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(8),
                                        child: Image.network(
                                          templeItem.templeThumbnail,
                                          width: double.infinity,
                                          height: 190,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      Positioned(
                                        right: 4,
                                        top: 4,
                                        child: IconButton(
                                          icon: CustomSvgIcons(
                                              icon: SvgIcons.favoriteheart),
                                          onPressed: () {},
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    templeItem.templeName,
                                    style: const TextStyle(
                                      fontFamily: 'Manrope',
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      Text(
                                        templeItem.mainDeityName,
                                        style: const TextStyle(
                                          fontFamily: 'Manrope',
                                          fontSize: 12,
                                          color: Color(0xff020101),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          CustomSvgIcons(
                                            icon: SvgIcons.location,
                                            width: 16,
                                            height: 16,
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            templeItem.city,
                                            style: const TextStyle(
                                              fontFamily: 'Manrope',
                                              fontSize: 12,
                                              color: Color(0xff020101),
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
                        ),
                      );
                    }).toList(),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
