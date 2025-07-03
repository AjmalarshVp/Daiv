import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/astro/presentation/screens/talk_to_astrologer_screen.dart';
import 'package:daiv/utils/common_widgets/common_border.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class MyCartWidget extends StatefulWidget {
  final String cartImage;
  final String PujariName;
  final String selectedPrize;
  final String selectedPreference;
  final String scheduleDate;
  final String timeslot;
  final String mode;

  MyCartWidget({
    required this.cartImage,
    required this.PujariName,
    required this.selectedPrize,
    required this.selectedPreference,
    required this.mode,
    required this.timeslot,
    required this.scheduleDate,
  });

  @override
  _MyCartWidgetState createState() => _MyCartWidgetState();
}

class _MyCartWidgetState extends State<MyCartWidget> {
  int _currentIndex = 0;
  int quantity = 0;

  void decrementQuantity() {
    if (quantity > 0) {
      setState(() {
        quantity--;
      });
    }
  }

  void incrementQuantity() {
    setState(() {
      quantity++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;
    return CustomPaint(
      painter: GradientBorderPainter(),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.transparent,
          // boxShadow: [
          //   BoxShadow(
          //      color: Colors.transparent,
          //     blurRadius: 3,
          //     spreadRadius: 3,
          //     offset: Offset(0, 4), // Controls shadow direction
          //   ),
          // ],
        ),
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            // Image.network(
            //   widget.cartImage,
            //   width: 122,
            //   height: 121,
            // ),
            // SizedBox(width: 12),
            Container(
              // width: 122,
              // height: 121,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                // Apply gradient border
                border: Border.all(
                  width: 1, // Border width
                  color: Colors.transparent,
                ),
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFFAE6F29), // #AE6F29
                    Color(0xFFF2CF66), // #F2CF66
                    Color(0xFFFFEAAE), // #FFEAAE
                    Color(0xFFCD9738), // #CD9738
                  ],
                  stops: [0.0, 0.4, 0.7, 1.0],
                ),
              ),
              child: Padding(
                  padding: EdgeInsets.all(1.5),
                  child: CircleAvatar(
                    radius: 55.w,
                    backgroundImage: NetworkImage(widget.cartImage),
                  )
                  // ClipOval(
                  //   child: Container(
                  //     width: 120,
                  //     height: 120,
                  //     color: Colors.white,
                  //     child: Image.network(
                  //       widget.cartImage,
                  //       width: 120,
                  //       height: 120,
                  //       fit: BoxFit.fill,
                  //     ),
                  //   ),
                  // ),
                  ),
            ),
            SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      widget.PujariName.isNotEmpty ? widget.PujariName : '₹0',
                      style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 20,
                          fontFamily: 'CabinetGrotesk',
                          overflow: TextOverflow.ellipsis),
                    ),
                  ],
                ),
                SizedBox(height: 0),
                Row(
                  children: [
                    Text(
                      widget.selectedPrize,
                      style: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          overflow: TextOverflow.ellipsis),
                    ),
                    8.wGap,
                    Text(
                      widget.selectedPreference,
                      style: const TextStyle(
                          fontSize: 11,
                          color: Colors.grey,
                          overflow: TextOverflow.ellipsis),
                    ),
                  ],
                ),
                4.hGap,
                Text(widget.scheduleDate, style: style.regular14),
                4.hGap,
                Text(
                  widget.timeslot,
                  style: style.regular14,
                ),
                4.hGap,
                Text(widget.mode, style: style.regular14),
                4.hGap,
                Container(
                  padding:
                      EdgeInsets.symmetric(vertical: 8.w, horizontal: 10.w),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(
                      color: Colors.grey,
                      width: 1, // Border width
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Bhaglamukhi Pooja Havan',
                        style: style.regular12!
                            .copyWith(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
