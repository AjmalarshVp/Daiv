import 'package:daiv/module/pujari/data/model/filtered_pujari_model.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class PujariProfileWidget extends StatefulWidget {
  final String productName;
  final String imagePath;
  final String experiance;
  final String place;
  final String aboutText;
  final String ratings;
  final String headline1;
  final String headline2;
  final String headline3;
  final List<String> texts;
  final List<String> rituals;
  final List<String> languages;
  final List<Lineage> lineage;
  final String about;

  const PujariProfileWidget(
      {Key? key,
      required this.productName,
      required this.lineage,
      required this.experiance,
      required this.place,
      required this.aboutText,
      required this.ratings,
      required this.headline1,
      required this.headline2,
      required this.headline3,
      required this.texts,
      required this.rituals,
      required this.languages,
      required this.imagePath,
      required this.about})
      : super(key: key);

  @override
  _PujariProfileWidgetState createState() => _PujariProfileWidgetState();
}

class _PujariProfileWidgetState extends State<PujariProfileWidget> {
  bool showMore = false;

  @override
  Widget build(BuildContext context) {
    int visibleTextCount = showMore ? widget.texts.length : 3;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Container(
          //   width: double.infinity,
          //   height: 217,
          //   decoration: BoxDecoration(
          //     image: const DecorationImage(
          //       image: AssetImage(AssetsPath.profileimage),
          //       fit: BoxFit.contain,
          //     ),
          //     borderRadius: BorderRadius.circular(10),
          //   ),
          //   child: Stack(
          //     children: [
          //       Positioned(
          //         left: 16,
          //         bottom: -1,
          //         child: Container(
          //           width: 80,
          //           height: 80,
          //           decoration: BoxDecoration(
          //             shape: BoxShape.circle,
          //             // Apply gradient to the border
          //             border: Border.all(
          //               width: 1, // Border width
          //               color: Colors.transparent,
          //             ),
          //             gradient: const LinearGradient(
          //               colors: [
          //                 Color(0xFFAE6F29), // #AE6F29
          //                 Color(0xFFF2CF66), // #F2CF66
          //                 Color(0xFFFFEAAE), // #FFEAAE
          //                 Color(0xFFCD9738), // #CD9738
          //               ],
          //               begin: Alignment.topLeft,
          //               end: Alignment.bottomRight,
          //             ),
          //           ),
          //           child: ClipOval(
          //             child: Container(
          //               width: 80,
          //               height: 80,
          //               color: Colors.white,
          //               child: ClipOval(
          //                 child: Image.asset(
          //                   widget.imagePath,
          //                   fit: BoxFit.contain,
          //                 ),
          //               ),
          //             ),
          //           ),
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
          const SizedBox(height: 16),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Text(
              //   widget.productName,
              //   style: const TextStyle(
              //     fontSize: 24,
              //     fontWeight: FontWeight.w500,
              //     color: Colors.black,
              //     fontFamily: 'Cabinet Grotesk',
              //   ),
              // ),
              // Row(
              //   children: [
              //     SvgPicture.asset(
              //       SvgIcons.favIcon,
              //       height: 20,
              //       width: 20,
              //     ),
              //     SizedBox(
              //       width: 20,
              //     ),
              //     SvgPicture.asset(
              //       SvgIcons.shareIcon,
              //       height: 20,
              //       width: 20,
              //     ),
              //   ],
              // ),
            ],
          ),
          // const SizedBox(height: 2),
          // Text(
          //   widget.place,
          //   style: const TextStyle(
          //     fontSize: 16,
          //     color: Color(0xFF020101),
          //     fontWeight: FontWeight.bold,
          //     fontFamily: 'CabinetGrotesk',
          //   ),
          // ),
          const SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SvgPicture.asset(
                SvgIcons.starIcon,
                height: 16,
                width: 16,
                fit: BoxFit.cover,
              ),
              const SizedBox(
                width: 2,
              ),
              Text(
                widget.ratings,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                  fontFamily: 'Manrope',
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          // Text(
          //   widget.place,
          //   style: const TextStyle(
          //     fontSize: 14,
          //     color: Colors.black,
          //     fontWeight: FontWeight.w500,
          //     fontFamily: 'CabinetGrotesk',
          //   ),
          // ),
          const SizedBox(height: 6),
          Text(
            widget.about,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              fontFamily: 'Manrope',
            ),
          ),
          const SizedBox(height: 4),
          Text(
            widget.aboutText,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.grey,
              fontWeight: FontWeight.w500,
              fontFamily: 'Manrope',
            ),
          ),
          const SizedBox(height: 12),
          Text(
            widget.headline1,
            style: const TextStyle(
              fontFamily: 'Cabinet Grotesk',
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),

          Builder(builder: (context) {
            int visibleTextCount = showMore ? widget.languages.length : 3;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ...widget.languages.take(visibleTextCount).map((text) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 1),
                    child: Text(
                      text,
                      style: const TextStyle(
                        fontFamily: 'CabinetGrotesk',
                        fontWeight: FontWeight.w500,
                        fontSize: 13,
                        color: Color(0xFF67687C),
                      ),
                    ),
                  );
                }),
                if (widget.languages.length > 3)
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        setState(() {
                          showMore = !showMore;
                        });
                      },
                      child: Text(
                        showMore ? 'See Less' : 'See More',
                        style: const TextStyle(
                          fontFamily: 'CabinetGrotesk',
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                          color: Color(0xFFA06329),
                        ),
                      ),
                    ),
                  ),
              ],
            );
          }),
          // ...widget.languages.take(visibleTextCount).map((text) {
          //   return Padding(
          //     padding: const EdgeInsets.only(bottom: 12),
          //     child: Text(
          //       text,
          //       style: const TextStyle(
          //         fontFamily: 'CabinetGrotesk',
          //         fontWeight: FontWeight.w500,
          //         fontSize: 13,
          //         color: Color(0xFF67687C),
          //       ),
          //     ),
          //   );
          // }),
          // if (widget.languages.length > 3)
          //   Align(
          //     alignment: Alignment.centerRight,
          //     child: TextButton(
          //       onPressed: () {
          //         setState(() {
          //           showMore = !showMore;
          //         });
          //       },
          //       child: Text(
          //         showMore ? '' : 'See More',
          //         style: const TextStyle(
          //           fontFamily: 'Cabinet Grotesk',
          //           fontWeight: FontWeight.w500,
          //           fontSize: 14,
          //           color: Color(0xFFA06329),
          //         ),
          //       ),
          //     ),
          //   ),
          const SizedBox(height: 1),
          Text(
            widget.headline2,
            style: const TextStyle(
              fontFamily: 'Cabinet Grotesk',
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          ...widget.rituals.take(visibleTextCount).map((text) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                text,
                style: const TextStyle(
                  fontFamily: 'CabinetGrotesk',
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  color: Color(0xFF67687C),
                ),
              ),
            );
          }),
          if (widget.rituals.length > 3)
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  setState(() {
                    showMore = !showMore;
                  });
                },
                child: Text(
                  showMore ? '' : 'See More',
                  style: const TextStyle(
                    fontFamily: 'CabinetGrotesk',
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                    color: Color(0xFFA06329),
                  ),
                ),
              ),
            ),
          const SizedBox(height: 12),
          Text(
            widget.headline3,
            style: const TextStyle(
              fontFamily: 'Cabinet Grotesk',
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          ...widget.texts.take(visibleTextCount - 1).map((text) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                text,
                style: const TextStyle(
                  fontFamily: 'CabinetGrotesk',
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  color: Color(0xFF67687C),
                ),
              ),
            );
          }),
          const SizedBox(height: 12),
          const Text(
            'Lineage or Traditional',
            style: TextStyle(
              fontFamily: 'Cabinet Grotesk',
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),

          ...List.generate(widget.lineage.length, (ind) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                widget.lineage[ind].lineAgeOrTradition ?? '',
                style: const TextStyle(
                  fontFamily: 'CabinetGrotesk',
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  color: Color(0xFF67687C),
                ),
              ),
            );
          }),
          if (widget.texts.length > visibleTextCount)
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 18),
                    child: Text(
                      widget.texts[visibleTextCount - 1],
                      style: const TextStyle(
                        fontFamily: 'CabinetGrotesk',
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                        color: Color(0xFF67687C),
                      ),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      showMore = !showMore;
                    });
                  },
                  child: Text(
                    showMore ? '' : 'See More',
                    style: const TextStyle(
                      fontFamily: 'Cabinet Grotesk',
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                      color: Color(0xFFA06329),
                      decoration: TextDecoration.underline,
                      decorationColor: Color(0xFFFFA06329),
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
