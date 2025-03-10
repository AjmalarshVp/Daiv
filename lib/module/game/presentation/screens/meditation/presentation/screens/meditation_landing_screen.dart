import 'package:daiv/module/game/presentation/screens/meditation/presentation/widget/meditation_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class MeditationLandingScreen extends StatefulWidget {
  const MeditationLandingScreen({super.key});

  @override
  State<MeditationLandingScreen> createState() =>
      _MeditationLandingScreenState();
}

class _MeditationLandingScreenState extends State<MeditationLandingScreen> {
  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;
    return CustomScaffold(
      appBar: CustomAppBar(title: appLocalization.mindfulArcade),
      body: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            // decoration: const BoxDecoration(
            //   image: DecorationImage(
            //     image: AssetImage(AssetsPath.jumbleLandingBg),
            //     fit: BoxFit.cover,
            //   ),
            // ),
          ),
          Image.asset(
            AssetsPath.mindfulArcadeIcon,
            width: 200,
            height: 200,
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 150),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const MeditationContainer(),
                  const SizedBox(height: 5),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CommonElevatedButton(
                      label: appLocalization.playNow,
                      width: 370,
                      height: 50,
                      onPressed: () {
                        context.push(Routes.meditationLevelScreen);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
