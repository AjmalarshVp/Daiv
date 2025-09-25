import 'dart:async';

import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

class BottomBanner extends StatefulWidget {
  const BottomBanner({super.key});

  @override
  State<BottomBanner> createState() => _BottomBannerState();
}

class _BottomBannerState extends State<BottomBanner> {
  final List<String> texts = [
    'Seva Karyakarta',
    'Purohith',
    'Vyapari',
    'Temple'
  ];

  int currentIndex = 0;

  late Timer timer;

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(seconds: 2), (Timer t) {
      setState(() {
        currentIndex = (currentIndex + 1) % texts.length;
      });
    });
  }

  @override
  void dispose() {
    timer.cancel(); // always cancel timers to avoid memory leaks
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final double size = MediaQuery.of(context).size.width;
    return ClipRRect(
      borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24), topRight: Radius.circular(24)),
      child: Stack(
        children: [
          // Background image
          Image.asset(
            AssetsPath.battomBannerBackground,
            width: MediaQuery.of(context).size.width,
            height: 220.h,
            fit: BoxFit.cover,
          ),
          // Content on top of image
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Have More Questions on',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Red Hat Display'),
                ),
                const Text(
                  'Poojas?',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Red Hat Display'),
                ),
                4.hGap,
                const Text(
                  'Join Daiv Community Channel ',
                  style: TextStyle(
                      color: Colors.yellow,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Red Hat Display'),
                ),
                const Text(
                  'and get blessed! ',
                  style: TextStyle(
                      color: Colors.yellow,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Red Hat Display'),
                ),
                // Row(
                //   children: [
                //     const Text(
                //       'as',
                //       style: TextStyle(
                //           color: Colors.white,
                //           fontSize: 14,
                //           fontWeight: FontWeight.w500,
                //           fontFamily: 'Red Hat Display'),
                //     ),
                //     const SizedBox(width: 4),
                //     AnimatedSwitcher(
                //       duration: const Duration(milliseconds: 500),
                //       transitionBuilder: (child, animation) {
                //         return FadeTransition(opacity: animation, child: child);
                //       },
                //       child: Text(
                //         texts[currentIndex],
                //         key: ValueKey<String>(
                //             texts[currentIndex]), // important for animation
                //         style: const TextStyle(
                //             color: Colors.yellow,
                //             fontSize: 14,
                //             fontWeight: FontWeight.w500,
                //             fontFamily: 'Red Hat Display'),
                //       ),
                //     ),
                //     // Text(
                //     //   'Seva Karyakarta',
                //     //   style: TextStyle(
                //     //       color: Colors.yellow,
                //     //       fontSize: 14,
                //     //       fontWeight: FontWeight.w500,
                //     //       fontFamily: 'Red Hat Display'
                //     //   ),
                //     // ),
                //   ],
                // ),
                12.hGap,
                CommonElevatedButton(
                  shadow: true,
                  label: 'Join',
                  height: 45.h,
                  width: 160.w,
                  onPressed: () async {
                    final Uri url =
                        Uri.parse('https://admin.daiv.co.in/welcome');

                    if (!await launchUrl(url)) {
                      throw Exception('Could not launch $url');
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
