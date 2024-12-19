import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/module/meditation/presentation/widget/meditation_widget.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';

class MeditationScreen extends StatefulWidget {
  const MeditationScreen({Key? key}) : super(key: key);

  @override
  State<MeditationScreen> createState() => _MeditationScreenState();
}

class _MeditationScreenState extends State<MeditationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: CustomAppBar(title: 'Mindful Arcade'),
      ),
      body: Stack(
        children: [

          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AssetsPath.jumbleLandingBg),
                fit: BoxFit.cover,
              ),
            ),
          ),

          Positioned(
            top: 160,
            left: 80,
            child: Image.asset(AssetsPath.meditation),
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
                      label: 'Play now !',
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
